From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {maintainers, mdwatch, nightdiamond-cursors}: update vimlinuz username
Date: Wed, 18 Mar 2026 18:58:27 +0000
Message-ID: <499817.rc2955600230@nixpkgs.nixlore.dev>
In-Reply-To: <499817.patch.d90ddb9d40d2@nixpkgs.nixlore.dev>
References: <499817@nixpkgs.nixlore.dev> <499817.patch.d90ddb9d40d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499817#discussion_r2955600230
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nightdiamond-cursors/package.nix b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
> @@ -23,10 +23,10 @@ stdenvNoCC.mkDerivation {
> [...]
>    meta = {
> -    homepage = "https://github.com/santoshxshrestha/NightDiamond-cursors";
> +    homepage = "https://github.com/vimlinuz/NightDiamond-cursors";
>      description = "NightDiamond cursor themes";
>      license = lib.licenses.gpl3Only;
>      platforms = lib.platforms.linux;
> -    maintainers = with lib.maintainers; [ santosh ];
> +    maintainers = with lib.maintainers; [ vimlinuz ];

Could you move this change into the "rename maintainer" commit? The maintainer rename should be applied treewide in a single atomic commit, otherwise eval fails when checking out transient commits.

The other package-specific changes should stay in their own commits, as you have them.

Of course, drop "and update the maintainer" from the commit message.
