From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Fri, 23 Oct 2026 04:17:59 +0000
Message-ID: <562580.rc4356040397@nixpkgs.nixlore.dev>
In-Reply-To: <562580.rc4353795805@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev> <562580.rc4353795805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#discussion_r4356040397
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -40,10 +41,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    hash = "sha256-mDJMETAasMXIH9yCh2zfeaPNQUaYlHjxz8jDf7LySaY=";
> +    hash = "sha256-BDXHpgQ0IXo+6EZv8AkclXOtwgYZl5F2u9xaHIrbc8s=";
>    };
>  
> -  cargoHash = "sha256-VPavc79U8AFhctktJ2Z2M75zguTGz7fhJGtMPXLqIgQ=";
> +  cargoHash = "sha256-uqJAfYL62R4GaDszaNloP3h1FNXZkxZfLAGBJk5zLmE=";
> +
> +  fidoMdsBlob = fetchurl {

Also, it gets rate-limited after a single request. This should not use the upstream URL.
