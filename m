From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: remove some superfluous definitions of CMAKE_BUILD_TYPE (just the trivial CMAKE_BUILD_TYPE=Release case)
Date: Fri, 28 Aug 2026 18:54:00 +0000
Message-ID: <557230.rc3883220842@nixpkgs.nixlore.dev>
In-Reply-To: <557230.patch.efaa8bb020b3@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev> <557230.patch.efaa8bb020b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230#discussion_r3883220842
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
> @@ -67,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
>      "-G Ninja"

Specifying ninja is actually also superfluous, that already happens if ninja is in `nativeBuildInputs`. But i suppose that is a cleanup for some other time, just noticed here.
