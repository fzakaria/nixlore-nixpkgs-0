From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Wed, 25 Mar 2026 09:58:52 +0000
Message-ID: <502634.rc2987090192@nixpkgs.nixlore.dev>
In-Reply-To: <502634.rc2983119751@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev> <502634.rc2983119751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#discussion_r2987090192
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nglview/default.nix b/pkgs/development/python-modules/nglview/default.nix
> @@ -18,32 +17,23 @@
> [...]
> -    owner = "nglviewer";
> -    repo = "nglview";
> -    tag = "v${version}";
> -    hash = "sha256-Dacsg3+asY0THJ5qrM7+IZCnc2rhCOrbOfN7Xai63Ac=";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-LAz/LFseKgpy4zkwh85ErgMIUkxapflTV4EtPtvCboM=";
>    };

The package has been broken for about a month. @sheepforce has made an effort to get the package to build again. I am assuming a good faith attempt here. 
@Guelakais as a maintainer of the package, do you have a concrete suggestion of how to fix it?
