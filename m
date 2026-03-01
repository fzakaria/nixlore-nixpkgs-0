From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pebl: init at 2.3.0
Date: Sun, 01 Mar 2026 06:20:19 +0000
Message-ID: <495398.rc2868505069@nixpkgs.nixlore.dev>
In-Reply-To: <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev> <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398#discussion_r2868505069
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pebl/package.nix b/pkgs/by-name/pe/pebl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  SDL2_mixer,
> +  SDL2_net,
> +  SDL2_gfx,
> +  curl,
> +  libpng,
> +}:
> +
> +clangStdenv.mkDerivation (finalAttrs: rec {

```suggestion
clangStdenv.mkDerivation (finalAttrs: {
```
