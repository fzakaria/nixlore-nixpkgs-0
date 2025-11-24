From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustreamer: add withPython option
Date: Mon, 24 Nov 2025 13:20:29 +0000
Message-ID: <430471.rc2556272319@nixpkgs.nixlore.dev>
In-Reply-To: <430471.rc2553727974@nixpkgs.nixlore.dev>
References: <430471@nixpkgs.nixlore.dev> <430471.rc2553727974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430471#discussion_r2556272319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
> @@ -36,6 +39,16 @@ stdenv.mkDerivation rec {
> [...]
> +  ++ lib.optionals withPython (
> +    with python3Packages;
> +    [
> +      python3
> +      setuptools
> +      wheel
> +      build
> +      pip

Hmmm, then they are doing something custom
