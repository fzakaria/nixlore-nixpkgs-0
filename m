From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: add irogb core
Date: Fri, 13 Nov 2026 04:23:16 +0000
Message-ID: <569259.rc4559627018@nixpkgs.nixlore.dev>
In-Reply-To: <569259.patch.59e72c044ec7@nixpkgs.nixlore.dev>
References: <569259@nixpkgs.nixlore.dev> <569259.patch.59e72c044ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569259#discussion_r4559627018
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/irogb.nix b/pkgs/by-name/li/libretroPackages/cores/irogb.nix
> @@ -0,0 +1,39 @@
> [...]
> +  makefile = "Makefile";
> +
> +  # The `libretro` target is generated in its own separate CMake binary dir
> +  # while `mkLibretroCore` expects it at the current working dir
> +  postBuild = "cd src/frontend/libretro";
> +
> +  meta = {
> +    description = "A libretro port of the IroGB Game Boy Color emulator";

```suggestion
    description = "Libretro port of the IroGB Game Boy Color emulator";
```
