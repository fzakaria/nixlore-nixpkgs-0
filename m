From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irori{,-unwrapped}: init at 1.5.0
Date: Mon, 30 Nov 2026 23:54:54 +0000
Message-ID: <595775.rc4747203874@nixpkgs.nixlore.dev>
In-Reply-To: <595775.patch.c2af774b4570@nixpkgs.nixlore.dev>
References: <595775@nixpkgs.nixlore.dev> <595775.patch.c2af774b4570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595775#discussion_r4747203874
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +  ];
> +
> +  cargoHash = "sha256-0+ykIDCijIsmz9fhmxerpee2OvQ67BGy0QUmy4Pe140=";
> +
> +  env = {
> +    CARGO_PROFILE_RELEASE_LTO = lto;
> +    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
> +    ZSTD_SYS_USE_PKG_CONFIG = true;

these can be removed given recent rust builder work
