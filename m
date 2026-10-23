From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Fri, 23 Oct 2026 17:51:09 +0000
Message-ID: <572291.rc4362601178@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.651ebd75e278@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.651ebd75e278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4362601178
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bigloo/package.nix b/pkgs/by-name/bi/bigloo/package.nix
> @@ -71,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2Plus;
>      platforms = lib.platforms.unix;
>      maintainers = with lib.maintainers; [ thoughtpolice ];
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64; # segfault during build

```suggestion
```

Bigloo appears to build on Darwin now.
