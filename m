From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: add patches
Date: Wed, 06 May 2026 20:10:19 +0000
Message-ID: <517316.rc3197172588@nixpkgs.nixlore.dev>
In-Reply-To: <517316.patch.501aab04c33c@nixpkgs.nixlore.dev>
References: <517316@nixpkgs.nixlore.dev> <517316.patch.501aab04c33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517316#discussion_r3197172588
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/0002-PR-725-inliniac-Revert-previous-and-always-set-offse.patch b/pkgs/tools/misc/file/0002-PR-725-inliniac-Revert-previous-and-always-set-offse.patch
> @@ -0,0 +1,35 @@
> [...]
> + #include "file.h"
> +
> + #ifndef	lint
> +-FILE_RCSID("@(#)$File: softmagic.c,v 1.362 2026/03/23 14:23:11 christos Exp $")
> ++FILE_RCSID("@(#)$File: softmagic.c,v 1.363 2026/04/12 22:15:14 christos Exp $")
> + #endif	/* lint */
> +
> + #include "magic.h"

It might be worth removing this hunk to avoid any conflicts (e.g. if another patch that touches this file were to be added); it's what I did for the other patch as well. If this one applies without changing anything though, then maybe there's no need to touch it

```suggestion
```
