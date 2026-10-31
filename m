From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cxx: rename from pycxx
Date: Sat, 31 Oct 2026 20:45:49 +0000
Message-ID: <581449.rc4433234667@nixpkgs.nixlore.dev>
In-Reply-To: <581449.patch.49eafd5de7ba@nixpkgs.nixlore.dev>
References: <581449@nixpkgs.nixlore.dev> <581449.patch.49eafd5de7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581449#discussion_r4433234667
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cxx/default.nix b/pkgs/development/python-modules/cxx/default.nix
> @@ -7,7 +7,7 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "pycxx";
> +  pname = "cxx";

imho this should be moved with an implicit alias
