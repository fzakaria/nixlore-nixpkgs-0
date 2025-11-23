From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustreamer: add withPython option
Date: Sun, 23 Nov 2025 03:17:09 +0000
Message-ID: <430471.rc2553727974@nixpkgs.nixlore.dev>
In-Reply-To: <430471.patch.edd83ee480ce@nixpkgs.nixlore.dev>
References: <430471@nixpkgs.nixlore.dev> <430471.patch.edd83ee480ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430471#discussion_r2553727974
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

You are sure about those 4 packages? Usually adding wheel is not necessary in all python packages. Also how is pip used?
