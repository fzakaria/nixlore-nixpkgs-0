From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requirements-detector: 1.3.2 -> 1.6.0, unbreak
Date: Tue, 13 Oct 2026 20:19:25 +0000
Message-ID: <573285.rc4263578897@nixpkgs.nixlore.dev>
In-Reply-To: <573285.rc4262715996@nixpkgs.nixlore.dev>
References: <573285@nixpkgs.nixlore.dev> <573285.rc4262715996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573285#discussion_r4263578897
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requirements-detector/default.nix b/pkgs/development/python-modules/requirements-detector/default.nix
> @@ -3,44 +3,36 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "requirements-detector";
> -  version = "1.3.2";
> +  version = "1.6.0";
>    pyproject = true;

It should be the default for python3Packages after the current staging-next iteration so it is not needed
