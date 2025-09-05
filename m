From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages: add gfx1151 to gpuTargets
Date: Fri, 05 Sep 2025 15:19:42 +0000
Message-ID: <440359.rc2325384721@nixpkgs.nixlore.dev>
In-Reply-To: <440359.patch.f781c49241ca@nixpkgs.nixlore.dev>
References: <440359@nixpkgs.nixlore.dev> <440359.patch.f781c49241ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440359#discussion_r2325384721
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
> @@ -25,6 +25,7 @@
>        "gfx1100"
>        "gfx1101"
>        "gfx1102"
> +      "gfx1151"

```suggestion
```

This version of CK doesn't build with this target
