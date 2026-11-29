From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Sun, 29 Nov 2026 18:39:51 +0000
Message-ID: <497957.rc4732646792@nixpkgs.nixlore.dev>
In-Reply-To: <497957.rc4707070201@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev> <497957.rc4707070201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#discussion_r4732646792
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicad-netlist-reader/default.nix b/pkgs/development/python-modules/kicad-netlist-reader/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "build-backed" "build-backend"
> +  '';

The Problem in this case is: Since 2 Years, nobody has committed any code to this project. There are no open prs. I simply can't fetchpatch from source, because there is no patch in the source.
