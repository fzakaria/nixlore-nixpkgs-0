From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pebl: init at 2.3.0
Date: Sun, 01 Mar 2026 06:22:13 +0000
Message-ID: <495398.rc2868506495@nixpkgs.nixlore.dev>
In-Reply-To: <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev> <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398#discussion_r2868506495
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pebl/package.nix b/pkgs/by-name/pe/pebl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    -I${lib.getInclude SDL2_gfx}/include/SDL2
> +    -I${lib.getInclude curl}/include
> +  '';
> +
> +  installFlags = [ "PREFIX=${placeholder "out"}/" ];
> +
> +  meta = {
> +    description = "Psychology Experiment Building Language";

I don't think it's a good idea (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes).


```suggestion
    description = "Free cross-platform system for designing psychological experiments";
```
