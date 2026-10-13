From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: use gitMinimal as fallback
Date: Tue, 13 Oct 2026 14:52:48 +0000
Message-ID: <573415.rc4260213666@nixpkgs.nixlore.dev>
In-Reply-To: <573415.rc4255952092@nixpkgs.nixlore.dev>
References: <573415@nixpkgs.nixlore.dev> <573415.rc4255952092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573415#discussion_r4260213666
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
> @@ -224,13 +225,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -          gitMinimal
>            lsb-release
>            nodejs-slim
>            nodejs-slim.npm
>            xdg-utils
>          ]
>        } \
> +      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]} \

Thanks for the review. I made the changes that you requested.
