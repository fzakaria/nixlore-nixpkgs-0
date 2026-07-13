From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 13 Jul 2026 06:55:39 +0000
Message-ID: <536489.rc3568590951@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.576a3ba1e86f@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.576a3ba1e86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3568590951
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
> @@ -30,9 +30,11 @@
>    wayland-protocols,
>    wrapGAppsHook3,
>    cairo,
> +  callPackage,
>    openscad,
>    runCommand,
>    versionCheckHook,
> +  openscadPackages ? null,

Under which circumstances would `openscadPackages` be unavailable?
After all, we have `pkgs.openscadPackages`.
```suggestion
  openscadPackages,
```
