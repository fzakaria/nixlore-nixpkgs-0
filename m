From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro.gearsystem: init at 3.9.12
Date: Fri, 13 Nov 2026 04:17:17 +0000
Message-ID: <537212.rc4559591433@nixpkgs.nixlore.dev>
In-Reply-To: <537212.patch.1519486d926c@nixpkgs.nixlore.dev>
References: <537212@nixpkgs.nixlore.dev> <537212.patch.1519486d926c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537212#discussion_r4559591433
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  sourceRoot = "source/platforms/libretro";
> +  makefile = "Makefile";
> +
> +  extraNativeBuildInputs = [ gitMinimal ];
> +
> +  postPatch = ''
> +    # The libretro Makefile writes object files outside sourceRoot.

```suggestion

```
Please move this comment above the `postPatch`
