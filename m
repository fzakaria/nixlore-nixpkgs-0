From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: clean up channel blockers and add reasons
Date: Sun, 15 Nov 2026 17:00:48 +0000
Message-ID: <588573.rc4579319609@nixpkgs.nixlore.dev>
In-Reply-To: <588573.rc4578758332@nixpkgs.nixlore.dev>
References: <588573@nixpkgs.nixlore.dev> <588573.rc4578758332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588573#discussion_r4579319609
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -118,51 +114,56 @@ let
> [...]
> -          jobs.tests.cc-wrapper.llvmPackages.clang.x86_64-linux
> -          jobs.tests.cc-wrapper.llvmPackages.libcxx.x86_64-linux
> -          jobs.tests.cc-multilib-gcc.x86_64-linux
> -          jobs.tests.cc-multilib-clang.x86_64-linux
> -          jobs.tests.stdenv-inputs.x86_64-linux
> -          jobs.tests.stdenv.hooks.patch-shebangs.x86_64-linux
> -        */
> +        # Sanity check for QT

maybe `python3Packages.pyside6`? There seem to be very few qt6 packages that actually build on darwin too, and even fewer that are relevant/stable enough to put here...
