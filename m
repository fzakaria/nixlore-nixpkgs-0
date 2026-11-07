From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.1.0-unstable-2026-10-30
Date: Sat, 07 Nov 2026 22:00:03 +0000
Message-ID: <581011.rc4503900394@nixpkgs.nixlore.dev>
In-Reply-To: <581011.patch.3d9237d1b0f6@nixpkgs.nixlore.dev>
References: <581011@nixpkgs.nixlore.dev> <581011.patch.3d9237d1b0f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581011#discussion_r4503900394
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
> @@ -8,39 +8,26 @@
> [...]
>  
>    optimize ? "ReleaseFast",
>    simd ? true,
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libghostty-vt";
> -  version = "0.1.0-unstable-2026-08-06";
> +  version = "1.4.0";

Not technically correct. `libghostty-vt` started following its own versioning scheme, as of recently. Currently at 1.0.0
