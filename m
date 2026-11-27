From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Fri, 27 Nov 2026 10:30:36 +0000
Message-ID: <497957.rc4718264814@nixpkgs.nixlore.dev>
In-Reply-To: <497957.patch.149ba40c74c4@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev> <497957.patch.149ba40c74c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#discussion_r4718264814
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicad-netlist-reader/default.nix b/pkgs/development/python-modules/kicad-netlist-reader/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "kicad_netlist_reader";
> +  version = "7.0.1";
> +  pyproject = true;
> +
> +  strictDepsByDefault = true;

What is this ?!?!?!
