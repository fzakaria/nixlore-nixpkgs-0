From: "aljazerzen" <aljazerzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] zensical: 0.0.43 -> 0.0.51
Date: Tue, 04 Aug 2026 11:44:46 +0000
Message-ID: <546393.c5178532545@nixpkgs.nixlore.dev>
In-Reply-To: <546393@nixpkgs.nixlore.dev>
References: <546393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546393#issuecomment-5178532545
X-GitHub-Login: aljazerzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking deeper into this, it seems like there have been:
- new feature: support for the `markdown-exec` plugin
- new feature: excerpts in search results
- change: a few validation options now default to false - this will change some failing builds to now pass
- change: Pyodide CDN switched to unpkg.com
- ~25 bug fixes
- 2 security-motivated dependency bumps (pyo3 CVEs in 0.0.46, soupsieve in 0.0.51)

So overall, there is a small potential for breakage, but the changes are bug-fix dominated.

I say we backport this.
