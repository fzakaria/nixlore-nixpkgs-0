From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] webkitgtk: 2.52.6 -> 2.54.0
Date: Wed, 30 Sep 2026 13:59:11 +0000
Message-ID: <568159.r5367211697@nixpkgs.nixlore.dev>
In-Reply-To: <568159@nixpkgs.nixlore.dev>
References: <568159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568159#pullrequestreview-5367211697
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Related [security advisory](https://webkitgtk.org/security/WSA-2026-0006.html)
- Change should be acceptable for the release
- Verified that all of `webkitgtk_{4_1,6_0}`, `devhelp`, and `epiphany` build on `x86_64-linux`
- Verified basic functionality of `devhelp` and `epiphany` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
