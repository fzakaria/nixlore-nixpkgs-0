From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filera: init at 0.4.6
Date: Tue, 04 Nov 2025 05:34:32 +0000
Message-ID: <458290.rc2488772775@nixpkgs.nixlore.dev>
In-Reply-To: <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
References: <458290@nixpkgs.nixlore.dev> <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458290#discussion_r2488772775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filera/package.nix b/pkgs/by-name/fi/filera/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    webkitgtk_4_1
> +  ];
> +
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = cargoRoot;
> +
> +  meta = {
> +    description = "A modern file management application built with Tauri";

```suggestion
    description = "Modern file management application built with Tauri";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
