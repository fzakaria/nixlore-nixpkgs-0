From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.omd: 1.3.2 -> 2.0.0.alpha4
Date: Thu, 30 Apr 2026 09:27:43 +0000
Message-ID: <515015.rc3166941226@nixpkgs.nixlore.dev>
In-Reply-To: <515015.patch.d80b27ea6728@nixpkgs.nixlore.dev>
References: <515015@nixpkgs.nixlore.dev> <515015.patch.d80b27ea6728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515015#discussion_r3166941226
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
> @@ -1,29 +1,45 @@
> [...]
> +    hash = "sha256-5eZitDaNKSkLOsyPf5g5v9wdZZ3iVQGu8Ot4FHZZ3AI=";
>    };
>  
> -  preBuild = ''
> -    substituteInPlace src/dune --replace "bytes)" ")"
> -  '';
> +  propagatedBuildInputs = [
> +    dune-build-info

This should not be “propagated”.
