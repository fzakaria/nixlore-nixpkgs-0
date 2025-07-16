From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiotray-ng: 0.2.8 -> 0.2.9; adopt as maintainer
Date: Wed, 16 Jul 2025 07:42:49 +0000
Message-ID: <425697.rc2209556814@nixpkgs.nixlore.dev>
In-Reply-To: <425697.patch.4ebe27c7fafa@nixpkgs.nixlore.dev>
References: <425697@nixpkgs.nixlore.dev> <425697.patch.4ebe27c7fafa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425697#discussion_r2209556814
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
> @@ -113,22 +108,45 @@ stdenv.mkDerivation rec {
> [...]
> +  meta = {
>      description = "Internet radio player for linux";
>      homepage = "https://github.com/ebruck/radiotray-ng";
> -    license = licenses.gpl3;
> -    maintainers = [ ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ somasis ];

This should be a separate commit
