From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netlist2svg: init at 1.1.5
Date: Wed, 17 Jun 2026 19:52:08 +0000
Message-ID: <532190.rc3431034357@nixpkgs.nixlore.dev>
In-Reply-To: <532190.patch.c87c50b426ee@nixpkgs.nixlore.dev>
References: <532190@nixpkgs.nixlore.dev> <532190.patch.c87c50b426ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532190#discussion_r3431034357
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netlist2svg/package.nix b/pkgs/by-name/ne/netlist2svg/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +        touch $out
> +      '';
> +
> +  meta = {
> +    description = "Draw SVG digital circuits schematics from yosys JSON netlists";
> +    homepage = "https://github.com/ajsb85/netlist2svg";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

consider maintaining the package, otherwise it will get dropped as some point, because nobody cares about it.
