From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plot-function: init at unstable-2025-06-26
Date: Mon, 26 Oct 2026 15:21:48 +0000
Message-ID: <562959.rc4379026744@nixpkgs.nixlore.dev>
In-Reply-To: <562959.patch.fcd065d2dff9@nixpkgs.nixlore.dev>
References: <562959@nixpkgs.nixlore.dev> <562959.patch.fcd065d2dff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562959#discussion_r4379026744
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/openscad-packages/plot-function/default.nix b/pkgs/development/openscad-packages/plot-function/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  stdenv,
> +  runCommand,
> +  openscad,
> +  libName ? "plot-function",
> +}:
> +buildOpenSCADPackage (finalAttrs: {
> +  pname = "plot-function";
> +  version = "unstable-2025-06-26";

Our versions should always to start with number for package that don't have a known version we start it with `0-unstable-` followed by the date of the last commit.

```suggestion
  version = "0-unstable-2025-06-26";
```
