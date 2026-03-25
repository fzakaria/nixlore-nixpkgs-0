From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Wed, 25 Mar 2026 08:10:15 +0000
Message-ID: <502634.rc2986502680@nixpkgs.nixlore.dev>
In-Reply-To: <502634.rc2983119751@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev> <502634.rc2983119751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#discussion_r2986502680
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

So why exactly haven't you tried to fix it? To me, it looks like you didn't like the style of this package declaration and changed it accordingly. I didn't see a corresponding issue where I was linked, and you didn't even ask me if I wanted to fix it. Why? https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20state%3Aopen%20nglview
