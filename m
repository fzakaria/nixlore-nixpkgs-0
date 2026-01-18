From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] halide: 19.0.0 -> 21.0.0
Date: Sun, 18 Jan 2026 23:12:07 +0000
Message-ID: <481268.rc2702803895@nixpkgs.nixlore.dev>
In-Reply-To: <481268.rc2702796236@nixpkgs.nixlore.dev>
References: <481268@nixpkgs.nixlore.dev> <481268.rc2702796236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481268#discussion_r2702803895
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halide/package.nix b/pkgs/by-name/ha/halide/package.nix
> @@ -1,10 +1,9 @@
>  {
> -  stdenv,
> -  llvmPackages,
>    lib,
> +  stdenv,
> +  llvmPackages_19,

Indeed, I didn't check after updating to 21.0.0.
