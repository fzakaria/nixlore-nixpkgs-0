From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: 0.3.4 -> 0.6.25, add Linux support
Date: Mon, 10 Aug 2026 12:28:00 +0000
Message-ID: <550846.rc3749452369@nixpkgs.nixlore.dev>
In-Reply-To: <550846.patch.99b62438721e@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev> <550846.patch.99b62438721e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846#discussion_r3749452369
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -59,21 +103,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # environment, so build.rs would not see this as a variable; `env` is exported
> +  # for real.
> +  env.OPENLOGI_THEMES_DIR = "${gpuiComponentThemes}/themes";
> +
> +  # Upstream ships a prebuilt crates/openlogi-gui/icon/AppIcon.icns since 0.6.19,
> +  # so cargo-bundle needs no icon generation here (0.3.4 rendered one with resvg
> +  # + png2icns from design/icon/openlogi.svg, a file 0.6.x no longer contains).
> +  #

```suggestion
```

I don't think these comments are necessary.
