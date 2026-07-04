From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python{313,314}Packages.pendulum: fix the build on Darwin
Date: Sat, 04 Jul 2026 18:32:44 +0000
Message-ID: <538441.rc3523673744@nixpkgs.nixlore.dev>
In-Reply-To: <538441.rc3523670018@nixpkgs.nixlore.dev>
References: <538441@nixpkgs.nixlore.dev> <538441.rc3523670018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538441#discussion_r3523673744
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
> @@ -31,6 +28,13 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-zpBymeYhCy+yu6RPhOuN5xOVk6928hd3+oRsfiBPPuY=";
>    };
>  
> +  patches = [

We are fine with the rebuild count.
