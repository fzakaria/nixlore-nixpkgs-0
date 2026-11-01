From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:08:22 +0000
Message-ID: <581583.rc4436768093@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.f879e0672b00@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.f879e0672b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436768093
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motion/package.nix b/pkgs/by-name/mo/motion/package.nix
> @@ -47,8 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
>        veprbl
>      ];
>      platforms = lib.platforms.unix;
> -    # never built on aarch64-darwin since first introduction in nixpkgs
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;

Kill it, kill it with fire!
