From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Tue, 10 Feb 2026 02:11:49 +0000
Message-ID: <482877.rc2785423005@nixpkgs.nixlore.dev>
In-Reply-To: <482877.rc2780306056@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.rc2780306056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2785423005
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/source/fix-toolchain-prefix.patch b/pkgs/development/compilers/dart/source/fix-toolchain-prefix.patch
> @@ -0,0 +1,58 @@
> [...]
> +--- a/build/toolchain/linux/BUILD.gn
> ++++ b/build/toolchain/linux/BUILD.gn
> +@@ -63,7 +63,7 @@ template("gcc_toolchain_suite") {
> + }
> + 
> + gcc_toolchain_suite("arm") {
> +-  prefix = "arm-linux-gnueabihf-"
> ++  prefix = ""

It is now possible to build pkgsCross.gnu64.dart-source on arm64.
