From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnxcmp: init at 4.2.0
Date: Sun, 08 Feb 2026 03:27:21 +0000
Message-ID: <476718.rc2778443662@nixpkgs.nixlore.dev>
In-Reply-To: <476718.patch.a87c4b30fb15@nixpkgs.nixlore.dev>
References: <476718@nixpkgs.nixlore.dev> <476718.patch.a87c4b30fb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476718#discussion_r2778443662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnxcmp/package.nix b/pkgs/by-name/rn/rnxcmp/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  version = "4.2.0";
> +
> +  src = fetchurl {
> +    url = "https://terras.gsi.go.jp/ja/crx2rnx/RNXCMP_${finalAttrs.version}_src.tar.gz";
> +    hash = "sha256-mkUtKQiifFsxUsxCTgSIRyIcBl6X9rHxpYXHsMNPus4=";
> +  };
> +
> +  patchPhase =

```suggestion
  postPatch =
```
otherwise we break patches
