From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: add patches
Date: Wed, 06 May 2026 22:00:36 +0000
Message-ID: <517316.rc3197763647@nixpkgs.nixlore.dev>
In-Reply-To: <517316.rc3197172588@nixpkgs.nixlore.dev>
References: <517316@nixpkgs.nixlore.dev> <517316.rc3197172588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517316#discussion_r3197763647
X-GitHub-Login: mdaniels5757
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

Thanks for the suggestion, this makes it apply. Done.
