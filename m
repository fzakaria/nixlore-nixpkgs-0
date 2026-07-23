From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkward: init at 0.8.3
Date: Thu, 23 Jul 2026 13:27:01 +0000
Message-ID: <544035.rc3638451729@nixpkgs.nixlore.dev>
In-Reply-To: <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
References: <544035@nixpkgs.nixlore.dev> <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544035#discussion_r3638451729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkward/package.nix b/pkgs/by-name/rk/rkward/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +      mit
> +      bsd3
> +      cc0
> +      fdl12Only
> +    ];
> +    maintainers = [ maintainers.aliheidary1381 ];
> +    mainProgram = "rkward";
> +    platforms = platforms.linux;

```suggestion
    maintainers = [ lib.maintainers.aliheidary1381 ];
    mainProgram = "rkward";
    platforms = lib.platforms.linux;
```
