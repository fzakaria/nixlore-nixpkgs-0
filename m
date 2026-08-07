From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: support sparse registries
Date: Fri, 07 Aug 2026 18:16:19 +0000
Message-ID: <549664.c5220562667@nixpkgs.nixlore.dev>
In-Reply-To: <549664@nixpkgs.nixlore.dev>
References: <549664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549664#issuecomment-5220562667
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience having a separate directory per-registry invited more issues than it solved.

Also, non-sparse registries still exist, which don't support just fetching `{url}/config.json`, but instead they need a sparse git checkout. (See my PR if you want to steal it)

---

I should really work on finishing my own PR, though, since it also cleans up the fetcher quite a bit.
