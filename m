From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Thu, 18 Jun 2026 14:38:16 +0000
Message-ID: <491229.rc3436643870@nixpkgs.nixlore.dev>
In-Reply-To: <491229.patch.e8f0b963da95@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev> <491229.patch.e8f0b963da95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#discussion_r3436643870
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -2,47 +2,76 @@
> [...]
> +
>    frontend = stdenv.mkDerivation (finalAttrs: {
> -    inherit version;
> -    pname = "${pname}-webui";
> -    src = "${src}/webui";
> +    inherit version src;
> +    pname = "backrest-webui";
> +    sourceRoot = "${finalAttrs.src.name}/webui";

Structured attrs here as well.
