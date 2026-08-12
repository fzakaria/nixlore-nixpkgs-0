From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscadPackages.bosl2: init at 2.0.749
Date: Wed, 12 Aug 2026 08:54:26 +0000
Message-ID: <551689.rc3764951777@nixpkgs.nixlore.dev>
In-Reply-To: <551689.patch.0e385783ead7@nixpkgs.nixlore.dev>
References: <551689@nixpkgs.nixlore.dev> <551689.patch.0e385783ead7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551689#discussion_r3764951777
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/openscad-packages/bosl2/default.nix b/pkgs/development/openscad-packages/bosl2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "BelfrySCAD";
> +    repo = "BOSL2";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-YUJGllNgkw+w1fzsa8rzxyjKq2ZawrcuoRpqY7rTAxc=";
> +  };
> +
> +  meta = {
> +    description = "The Belfry OpenScad Library, v2.0. An OpenSCAD library of shapes, masks, and manipulators to make working with OpenSCAD easier. BETA";

```suggestion
    description = "Belfry OpenScad Library, v2.0 (beta) -- an OpenSCAD library of shapes, masks, and manipulators";
```
