From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Tue, 24 Mar 2026 17:17:34 +0000
Message-ID: <502634.rc2983119751@nixpkgs.nixlore.dev>
In-Reply-To: <502634.patch.951bb50d8ecd@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev> <502634.patch.951bb50d8ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#discussion_r2983119751
X-GitHub-Login: Guelakais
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

no. I didn't go to the trouble of building nglview from source just so you could change it. I think it's far more reliable to build nglview from source
