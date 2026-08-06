From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] glib: 2.88.1 -> 2.88.3
Date: Thu, 06 Aug 2026 18:10:33 +0000
Message-ID: <549707.r4877290761@nixpkgs.nixlore.dev>
In-Reply-To: <549707@nixpkgs.nixlore.dev>
References: <549707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549707#pullrequestreview-4877290761
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Fixes [CVE-2026-15588](https://www.cve.org/CVERecord?id=CVE-2026-15588)
- Verified that `glib` and `glib.passthru.tests` build on `x86_64-linux`
- Verified basic functionality of the `gapplication` binary on `x86_64-linux`

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
