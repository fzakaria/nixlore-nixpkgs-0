From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiredtiger: add riscv64-linux support
Date: Tue, 20 Oct 2026 19:37:10 +0000
Message-ID: <576417.rc4329430057@nixpkgs.nixlore.dev>
In-Reply-To: <576417.patch.dcc2dad49342@nixpkgs.nixlore.dev>
References: <576417@nixpkgs.nixlore.dev> <576417.patch.dcc2dad49342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576417#discussion_r4329430057
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiredtiger/package.nix b/pkgs/by-name/wi/wiredtiger/package.nix
> @@ -56,6 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
>        gpl2Only
>        gpl3Only
>      ];
> -    platforms = lib.intersectLists lib.platforms.unix lib.platforms.x86_64;
> +    platforms = lib.intersectLists lib.platforms.unix lib.platforms.x86_64 ++ [ "riscv64-linux" ];

```suggestion
    platforms = lib.platforms.unix;
```

Builds both on aarch64-darwin and loongarch64-linux.
