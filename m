From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 13:05:48 +0000
Message-ID: <476644.rc2659652159@nixpkgs.nixlore.dev>
In-Reply-To: <476644.rc2659633955@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev> <476644.rc2659633955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#discussion_r2659652159
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-portfolio-returns/default.nix b/pkgs/development/python-modules/fava-portfolio-returns/default.nix
> @@ -71,16 +70,10 @@ buildPythonPackage {
> [...]
>    # [1]: https://github.com/NixOS/nixpkgs/issues/255262
> -  preCheck = ''
> -    rm -rf src
> -  '';
> -
> -  pytestFlags = [
> -    "${placeholder "out"}"
> +  pytestFlagsArray = [

Done
