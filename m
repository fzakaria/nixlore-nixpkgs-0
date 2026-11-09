From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: change to pnpm 12
Date: Mon, 09 Nov 2026 20:36:02 +0000
Message-ID: <585658.rc4517681823@nixpkgs.nixlore.dev>
In-Reply-To: <585658.rc4517611757@nixpkgs.nixlore.dev>
References: <585658@nixpkgs.nixlore.dev> <585658.rc4517611757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585658#discussion_r4517681823
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
>        src
>        ;
>      inherit pnpm;
> -    fetcherVersion = 4;
> +    fetcherVersion = 5;
>      hash = "sha256-HS8uZNepvDefjrsG3buVLFCVv7sHvazcwdpcT3EQ/78=";

Oops forgot, don't know how the nixpkgs-review didn't fail 😬
