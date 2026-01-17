From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld64: fix zippered binaries
Date: Sat, 17 Jan 2026 21:43:09 +0000
Message-ID: <480889.rc2701654780@nixpkgs.nixlore.dev>
In-Reply-To: <480889.rc2701651468@nixpkgs.nixlore.dev>
References: <480889@nixpkgs.nixlore.dev> <480889.rc2701651468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480889#discussion_r2701654780
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ./patches/0016-Add-dyldinfo-to-the-ld64-build.patch
>      ./patches/0017-Fix-dyldinfo-build.patch
>      ./patches/0018-Use-STL-containers-instead-of-LLVM-containers.patch
> +    ./patches/0019-Fix-zippered-versions-macos-26.patch

Actually, the changes in the two upstream releases we’re behind by don’t look very invasive. Do you feel up for just doing a version bump here?
