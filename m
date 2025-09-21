From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Sun, 21 Sep 2025 11:10:14 +0000
Message-ID: <438016.rc2366179855@nixpkgs.nixlore.dev>
In-Reply-To: <438016.rc2365791608@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.rc2365791608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2366179855
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
> @@ -54,6 +54,10 @@ buildPythonPackage rec {
>      hash = "sha256-EvNelorfLOpYLGGZ1RSq4+jk6emuCWCKBdUop24iLf4=";
>    };
>  
> +  patches = [
> +    ./patches/test_neighbors.patch

OK, I'll remove it. Although i don't see how will anyone remember to re-enable it when it's fixed.
