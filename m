From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: remove unused/explicit nettle dependency
Date: Wed, 09 Dec 2026 21:34:38 +0000
Message-ID: <599239.r6269659904@nixpkgs.nixlore.dev>
In-Reply-To: <599239@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239#pullrequestreview-6269659904
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

webkitgtk changes LGTM:

- Not seeing any relevant mention of nettle in the source
- Verified that `webkitgtk_{4_1,6_0}{,.tests.pkg-config}` build on `x86_64-linux`
- Verified basic functionality of `epiphany` (revdep of `webkitgtk_6_0`) and `devhelp` (revdep of `webkitgtk_4_1`)
- Build output diff for `webkitgtk_{4_1,6_0}` looks harmless

Reviewed-by: thunze <thunze@users.noreply.github.com>
