From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro.jollycv: init at 0-unstable-2026-04-02
Date: Fri, 13 Nov 2026 04:18:41 +0000
Message-ID: <537221.rc4559598855@nixpkgs.nixlore.dev>
In-Reply-To: <537221.patch.8ea10bd28166@nixpkgs.nixlore.dev>
References: <537221@nixpkgs.nixlore.dev> <537221.patch.8ea10bd28166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537221#discussion_r4559598855
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/jollycv.nix b/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  sourceRoot = "source/libretro";
> +  makefile = "Makefile";
> +
> +  extraNativeBuildInputs = [ gitMinimal ];
> +
> +  postPatch = ''
> +    # The libretro Makefile writes object files outside sourceRoot.

```suggestion

```
Please move this above the `postPatch`
