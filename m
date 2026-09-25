From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.23.4 -> 0.25.0
Date: Fri, 25 Sep 2026 07:52:00 +0000
Message-ID: <566371.rc4102407432@nixpkgs.nixlore.dev>
In-Reply-To: <566371.patch.fabeabec80de@nixpkgs.nixlore.dev>
References: <566371@nixpkgs.nixlore.dev> <566371.patch.fabeabec80de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566371#discussion_r4102407432
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -63,23 +66,32 @@ let
>        };
>      } hookScript;
>  in
> -buildNpmPackage (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: {

Is a C compiler needed?  If not, use stdenvNoCC instead.
