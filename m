From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 25.10 -> 26.2.26
Date: Mon, 09 Mar 2026 17:56:04 +0000
Message-ID: <498286.rc2907046777@nixpkgs.nixlore.dev>
In-Reply-To: <498286.patch.0495ce73cdfa@nixpkgs.nixlore.dev>
References: <498286@nixpkgs.nixlore.dev> <498286.patch.0495ce73cdfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498286#discussion_r2907046777
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
> @@ -162,7 +162,9 @@ stdenv.mkDerivation (finalAttrs: {
>        lgpl21Plus
>        gpl2Plus
>      ];
> -    maintainers = [ "nick-linux8" ];
> +    maintainers = with lib.maintainers; [
> +      nick-linux
> +    ];

Welcome! You should squash your fixes into the commits which are fixed so there are only clean commits to merge.
