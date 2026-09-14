From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: request docs team for doc/ changes
Date: Mon, 14 Sep 2026 16:38:44 +0000
Message-ID: <563270.patch.a689b326b53a@nixpkgs.nixlore.dev>
In-Reply-To: <563270@nixpkgs.nixlore.dev>
References: <563270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563270/commits/a689b326b53af4f8961bd369319e67c3b34ca1a0
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 53 +++++++++++++++++++++++++++--------------------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 9386d521290d..11bd668201ec 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -91,15 +91,16 @@ pkgs/tools/package-management/nix/                    @Artturin @Ericson2314 @lo
 nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium @raitobezarius
 
 # Nixpkgs documentation
+/doc                             @NixOS/documentation-team
 /maintainers/scripts/db-to-md.sh @jtojnar @ryantm
 /maintainers/scripts/doc @jtojnar @ryantm
 
 # Contributor documentation
 /CONTRIBUTING.md
 /.github/PULL_REQUEST_TEMPLATE.md
-/doc/contributing.md @infinisil
+/doc/contributing.md @infinisil @NixOS/documentation-team
 /lib/README.md
-/doc/README.md
+/doc/README.md @NixOS/documentation-team
 /nixos/README.md
 /pkgs/README.md
 /pkgs/by-name/README.md
@@ -115,7 +116,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 
 # NixOS Render Docs
 /pkgs/by-name/ni/nixos-render-docs @GetPsyched @hsjobeki
-/doc/redirects.json                @GetPsyched
+/doc/redirects.json                @GetPsyched @NixOS/documentation-team
 /nixos/doc/manual/redirects.json   @GetPsyched
 
 # NixOS QEMU virtualisation
@@ -173,11 +174,11 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /pkgs/development/android*                    @NixOS/android
 /pkgs/development/mobile/android*             @NixOS/android
 /pkgs/applications/editors/android-studio*    @NixOS/android
-/doc/languages-frameworks/android*            @NixOS/android
+/doc/languages-frameworks/android*            @NixOS/android @NixOS/documentation-team
 /pkgs/by-name/an/android*                     @NixOS/android
 
 # Python-related code and docs
-/doc/languages-frameworks/python.section.md   @mweinelt
+/doc/languages-frameworks/python.section.md   @mweinelt @NixOS/documentation-team
 /maintainers/scripts/update-python-libraries  @mweinelt
 /pkgs/by-name/up/update-python-libraries      @mweinelt
 /pkgs/development/interpreters/python         @mweinelt
@@ -191,7 +192,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /pkgs/development/rocm-modules                @NixOS/rocm
 
 # Haskell
-/doc/languages-frameworks/haskell.section.md  @sternenseemann @maralorn @wolfgangwalther
+/doc/languages-frameworks/haskell.section.md  @sternenseemann @maralorn @wolfgangwalther @NixOS/documentation-team
 /maintainers/scripts/haskell                  @sternenseemann @maralorn @wolfgangwalther
 /pkgs/development/compilers/ghc               @sternenseemann @maralorn @wolfgangwalther
 /pkgs/development/compilers/ghc/9.6.6-debian-binary.nix  @sternenseemann @maralorn @wolfgangwalther @OPNA2608 @liberodark @NixOS/loongarch64
@@ -213,19 +214,19 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /pkgs/development/compilers/rust @NixOS/rust @alyssais
 /pkgs/build-support/rust @NixOS/rust
 /pkgs/build-support/rust/fetch-cargo-vendor* @TomaSajt
-/doc/languages-frameworks/rust.section.md @NixOS/rust
+/doc/languages-frameworks/rust.section.md @NixOS/rust @NixOS/documentation-team
 
 # Tcl
 /pkgs/development/interpreters/tcl  @fgaz
 /pkgs/development/libraries/tk      @fgaz
 /pkgs/top-level/tcl-packages.nix    @fgaz
 /pkgs/development/tcl-modules       @fgaz
-/doc/languages-frameworks/tcl.section.md @fgaz
+/doc/languages-frameworks/tcl.section.md @fgaz @NixOS/documentation-team
 
 # C compilers
 /pkgs/development/compilers/gcc
 /pkgs/development/compilers/llvm @NixOS/llvm
-/doc/toolchains/llvm.chapter.md @NixOS/llvm
+/doc/toolchains/llvm.chapter.md @NixOS/llvm @NixOS/documentation-team
 
 # Audio
 /nixos/modules/services/audio/snapserver.nix @mweinelt
@@ -245,9 +246,9 @@ pkgs/development/libraries/nss/ @ajs124 @lukegb @mweinelt
 pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 
 # Java
-/doc/languages-frameworks/java.section.md @NixOS/java
-/doc/languages-frameworks/gradle.section.md @NixOS/java
-/doc/languages-frameworks/maven.section.md @NixOS/java
+/doc/languages-frameworks/java.section.md @NixOS/java @NixOS/documentation-team
+/doc/languages-frameworks/gradle.section.md @NixOS/java @NixOS/documentation-team
+/doc/languages-frameworks/maven.section.md @NixOS/java @NixOS/documentation-team
 /nixos/modules/programs/java.nix @NixOS/java
 /pkgs/top-level/java-packages.nix @NixOS/java
 
@@ -290,7 +291,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/by-name/es/esphome @mweinelt
 
 # Linux kernel
-/doc/packages/linux.section.md @NixOS/linux-kernel
+/doc/packages/linux.section.md @NixOS/linux-kernel @NixOS/documentation-team
 /lib/kernel.nix @NixOS/linux-kernel
 /nixos/doc/manual/configuration/linux-kernel.chapter.md @NixOS/linux-kernel
 /nixos/modules/system/boot/kernel.nix @NixOS/linux-kernel
@@ -317,7 +318,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/tests/knot.nix @mweinelt
 
 # Web servers
-/doc/packages/nginx.section.md @leona-ya @Ma27
+/doc/packages/nginx.section.md @leona-ya @Ma27 @NixOS/documentation-team
 /pkgs/servers/http/nginx/ @helsinki-Jo @leona-ya @Ma27
 /nixos/modules/services/web-servers/nginx/ @leona-ya @Ma27
 
@@ -332,7 +333,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/build-support/agda                  @NixOS/agda
 /pkgs/top-level/agda-packages.nix         @NixOS/agda
 /pkgs/development/libraries/agda          @NixOS/agda
-/doc/languages-frameworks/agda.section.md @NixOS/agda
+/doc/languages-frameworks/agda.section.md @NixOS/agda @NixOS/documentation-team
 /nixos/tests/agda                         @NixOS/agda
 
 # Idris
@@ -349,7 +350,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/applications/editors/emacs/elisp-packages @NixOS/emacs
 /pkgs/applications/editors/emacs                @NixOS/emacs
 /pkgs/top-level/emacs-packages.nix              @NixOS/emacs
-/doc/packages/emacs.section.md                  @NixOS/emacs
+/doc/packages/emacs.section.md                  @NixOS/emacs @NixOS/documentation-team
 /nixos/modules/services/editors/emacs.md        @NixOS/emacs
 
 # Kakoune
@@ -363,7 +364,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 
 # Neovim
 /pkgs/applications/editors/neovim           @NixOS/neovim
-/doc/languages-frameworks/neovim.section.md @NixOS/neovim
+/doc/languages-frameworks/neovim.section.md @NixOS/neovim @NixOS/documentation-team
 
 # VimPlugins
 /pkgs/applications/editors/vim/plugins         @NixOS/neovim
@@ -375,7 +376,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/applications/editors/vscode/extensions
 
 # PHP interpreter, packages, extensions, tests and documentation
-/doc/languages-frameworks/php.section.md          @aanderse @ma27 @talyz
+/doc/languages-frameworks/php.section.md          @aanderse @ma27 @talyz @NixOS/documentation-team
 /nixos/tests/php                                  @aanderse @ma27 @talyz
 /pkgs/build-support/php/build-pecl.nix            @aanderse @ma27 @talyz
 /pkgs/development/interpreters/php       @jtojnar @aanderse @ma27 @talyz
@@ -385,10 +386,10 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 # Docker tools
 /pkgs/build-support/docker                       @roberth @jhol
 /nixos/tests/docker-tools*                       @roberth @jhol
-/doc/build-helpers/images/dockertools.section.md @roberth @jhol
+/doc/build-helpers/images/dockertools.section.md @roberth @jhol @NixOS/documentation-team
 
 # Go
-/doc/languages-frameworks/go.section.md @kalbasit @Mic92
+/doc/languages-frameworks/go.section.md @kalbasit @Mic92 @NixOS/documentation-team
 /pkgs/build-support/go @kalbasit @Mic92
 /pkgs/development/compilers/go @kalbasit @Mic92
 
@@ -405,7 +406,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/by-name/ne/nemo-*        @mkg20001
 
 # Xfce
-/doc/hooks/xfce4-dev-tools.section.md @NixOS/xfce
+/doc/hooks/xfce4-dev-tools.section.md @NixOS/xfce @NixOS/documentation-team
 
 # terraform providers
 /pkgs/applications/networking/cluster/terraform-providers @zowoq
@@ -419,12 +420,12 @@ nixos/tests/forgejo.nix               @adamcstephens @bendlas @christoph-heiss @
 /pkgs/build-support/dotnet                  @corngood
 /pkgs/development/compilers/dotnet          @corngood
 /pkgs/test/dotnet                           @corngood
-/doc/languages-frameworks/dotnet.section.md @corngood
+/doc/languages-frameworks/dotnet.section.md @corngood @NixOS/documentation-team
 
 # Node.js
 /pkgs/build-support/node/build-npm-package      @winterqt
 /pkgs/build-support/node/prefetch-npm-deps      @winterqt
-/doc/languages-frameworks/javascript.section.md @winterqt
+/doc/languages-frameworks/javascript.section.md @winterqt @NixOS/documentation-team
 /pkgs/development/tools/pnpm                    @Scrumplex @gepbird
 /pkgs/build-support/node/fetch-pnpm-deps        @Scrumplex @gepbird
 /pkgs/test/pnpm                                 @Scrumplex @gepbird
@@ -441,7 +442,7 @@ nixos/tests/forgejo.nix               @adamcstephens @bendlas @christoph-heiss @
 
 # Zig
 /pkgs/development/compilers/zig @RossComputerGuy
-/doc/hooks/zig.section.md       @RossComputerGuy
+/doc/hooks/zig.section.md       @RossComputerGuy @NixOS/documentation-team
 
 # Buildbot
 nixos/modules/services/continuous-integration/buildbot @Mic92
@@ -479,7 +480,7 @@ pkgs/by-name/lx/lxc*                    @adamcstephens
 # installShellFiles
 /pkgs/by-name/in/installShellFiles/*     @Ericson2314
 /pkgs/test/install-shell-files/*         @Ericson2314
-/doc/hooks/installShellFiles.section.md  @Ericson2314
+/doc/hooks/installShellFiles.section.md  @Ericson2314 @NixOS/documentation-team
 
 # Darwin
 /pkgs/by-name/ap/apple-sdk                     @NixOS/darwin-core
@@ -506,7 +507,7 @@ pkgs/by-name/te/teleport*     @arianvp @justinas @sigma @tomberek @techknowlogic
 pkgs/by-name/wa/warp-terminal/  @emilytrau @imadnyc @4evy @johnrtitor
 
 # Nim
-/doc/languages-frameworks/nim.section.md  @NixOS/nim
+/doc/languages-frameworks/nim.section.md  @NixOS/nim @NixOS/documentation-team
 /pkgs/build-support/build-nim-package.nix @NixOS/nim
 /pkgs/build-support/build-nim-sbom.nix    @NixOS/nim
 /pkgs/top-level/nim-overrides.nix         @NixOS/nim
