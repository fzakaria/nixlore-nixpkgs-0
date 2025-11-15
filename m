From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midish: init at 1.4.1
Date: Sat, 15 Nov 2025 11:59:46 +0000
Message-ID: <461879.rc2529844873@nixpkgs.nixlore.dev>
In-Reply-To: <461879.patch.e7d5b2abac08@nixpkgs.nixlore.dev>
References: <461879@nixpkgs.nixlore.dev> <461879.patch.e7d5b2abac08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461879#discussion_r2529844873
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midish/package.nix b/pkgs/by-name/mi/midish/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  alsa-lib,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
