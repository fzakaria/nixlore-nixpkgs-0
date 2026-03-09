From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 25.10 -> 26.2.26
Date: Mon, 09 Mar 2026 18:06:58 +0000
Message-ID: <498286.rc2907101433@nixpkgs.nixlore.dev>
In-Reply-To: <498286.rc2907046777@nixpkgs.nixlore.dev>
References: <498286@nixpkgs.nixlore.dev> <498286.rc2907046777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498286#discussion_r2907101433
X-GitHub-Login: nick-linux8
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

Yeah I was hoping nobody noticed till it was done. Thank You should be ready whenever you get a chance
