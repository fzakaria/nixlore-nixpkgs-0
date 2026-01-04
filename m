From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 20:35:40 +0000
Message-ID: <476644.rc2659912839@nixpkgs.nixlore.dev>
In-Reply-To: <476644.rc2659563904@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev> <476644.rc2659563904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#discussion_r2659912839
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-portfolio-returns/default.nix b/pkgs/development/python-modules/fava-portfolio-returns/default.nix
> @@ -71,16 +70,8 @@ buildPythonPackage {
> [...]
> -  preCheck = ''
> -    rm -rf src
> -  '';
> -
> -  pytestFlags = [
> -    "${placeholder "out"}"
> +  pytestFlagsArray = [
> +    "--import-mode=importlib"

Done.
