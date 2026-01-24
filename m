From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: 3.3.1 -> 3.3.2
Date: Sat, 24 Jan 2026 03:37:21 +0000
Message-ID: <482880.rc2723551028@nixpkgs.nixlore.dev>
In-Reply-To: <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
References: <482880@nixpkgs.nixlore.dev> <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482880#discussion_r2723551028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
> @@ -55,9 +56,16 @@ stdenv.mkDerivation rec {
> [...]
> +    tag = "v${version}";
> +    sha256 = "sha256-rU2uMhk7Hx9hrLR/iH2tHkJ2z4cVmJB3ISlvY6dfQKU=";
>    };
> +  patches = [
> +    (fetchpatch {
> +      # "change to cmake_minimum_required(VERSION 3.5) to fix CI"
> +      url = "https://github.com/Wargus/wargus/commit/e89e121edadaf3ab365263c68b5baec305a5c65f.patch";
> +      sha256 = "sha256-4XbYHlGdh1nchsZ2LEd7eartJZ+VhIo/imQEQH+yPwk=";

```suggestion
      sha256 = "sha256-9FgflNyqZUrBY1prOahicnjslMxxUrK2bLspfGeZ6Os=";
```
