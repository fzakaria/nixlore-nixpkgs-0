From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage-webadmin: init at v0.2.3
Date: Thu, 26 Nov 2026 05:57:43 +0000
Message-ID: <593395.rc4704432105@nixpkgs.nixlore.dev>
In-Reply-To: <593395.patch.5f63715c7e25@nixpkgs.nixlore.dev>
References: <593395@nixpkgs.nixlore.dev> <593395.patch.5f63715c7e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593395#discussion_r4704432105
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage-webadmin/package.nix b/pkgs/by-name/ga/garage-webadmin/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      nickcao
> +      _0x4A6F
> +      teutat3s
> +      herbetom
> +      anish
> +    ];
> +  };
> +  platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
```
should we let it default to `nodejs.meta.platforms`?
