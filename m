From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solarus: add zerone-coder as maintainer
Date: Thu, 20 Nov 2025 14:46:53 +0000
Message-ID: <463489.rc2546348309@nixpkgs.nixlore.dev>
In-Reply-To: <463489.patch.6e40f1275a64@nixpkgs.nixlore.dev>
References: <463489@nixpkgs.nixlore.dev> <463489.patch.6e40f1275a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463489#discussion_r2546348309
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
> @@ -79,5 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>      maintainers = with lib.maintainers; [ marcin-serwin ];
>      platforms = lib.platforms.linux;
> +    # added zerone-coder as maintainer

I don't quite understand what you want to do...
