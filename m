From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmdg: init at 1.05-unstable-2026-06-11
Date: Thu, 23 Jul 2026 21:59:57 +0000
Message-ID: <534958.rc3641649730@nixpkgs.nixlore.dev>
In-Reply-To: <534958.patch.51557f9e30d2@nixpkgs.nixlore.dev>
References: <534958@nixpkgs.nixlore.dev> <534958.patch.51557f9e30d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534958#discussion_r3641649730
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmdg/package.nix b/pkgs/by-name/cm/cmdg/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "069abc1f2c249ffef49cb3910e8f901639de7618";
> +    hash = "sha256-wUC90UucAHkNvjvU2vEp35tpOAzNavLi8qJCgIG14Bc=";
> +  };
> +
> +  vendorHash = "sha256-r6gjZOWcztX0N9BualwRFulxo/zlA3fvF1CNjIeSZd0=";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
This is the default for `buildGoModule`.
