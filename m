From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Thu, 26 Nov 2026 10:41:56 +0000
Message-ID: <497957.rc4707172444@nixpkgs.nixlore.dev>
In-Reply-To: <497957.patch.149ba40c74c4@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev> <497957.patch.149ba40c74c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#discussion_r4707172444
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicad-netlist-reader/default.nix b/pkgs/development/python-modules/kicad-netlist-reader/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +  pythonImportsCheck = [ "kicad_netlist_reader" ];
> +
> +  meta = {
> +    description = "KiCad python module for interpreting generic netlists which can be used to generate Bills of materials.";
> +    homepage = "https://github.com/peterpolidoro/kicad_netlist_reader";

The project README gives https://github.com/janelia-python/kicad_netlist_reader as the homepage for the project. It looks like both repositories are more-or-less identical, but I'd like to add a comment explaining why we're picking this one rather than the one given in the project README.
