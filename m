From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slinktool: init at 4.5.0
Date: Sun, 04 Jan 2026 10:00:06 +0000
Message-ID: <476795.rc2659549635@nixpkgs.nixlore.dev>
In-Reply-To: <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
References: <476795@nixpkgs.nixlore.dev> <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476795#discussion_r2659549635
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slinktool/package.nix b/pkgs/by-name/sl/slinktool/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "EarthScope";
> +    repo = "slinktool";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4UUvjlSqtBTiO200pb4FEFXEvUAmA4OlegrgF4wZII4=";
> +  };
> +
> +  # slinktool uses K&R-style function pointers in some places; fails with modern GCC
> +  NIX_CFLAGS_COMPILE = [ "-std=gnu89" ];

```suggestion
  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
```
