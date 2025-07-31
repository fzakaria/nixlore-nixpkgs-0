From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] haskellPackages.skeletest: drop outdated broken flag
Date: Thu, 31 Jul 2025 10:48:43 +0000
Message-ID: <429810.patch.57500a368893@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/57500a368893dad05cb276472176c377045d7a60
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../transitive-broken.yaml                    | 24 ++++++-------------
 .../haskell-modules/hackage-packages.nix      | 17 ++++++-------
 3 files changed, 14 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 75bb85edb152..49c955e2306d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5583,7 +5583,6 @@ broken-packages:
   - sjsp # failure in job https://hydra.nixos.org/build/233225141 at 2023-09-02
   - SJW # failure in job https://hydra.nixos.org/build/233209689 at 2023-09-02
   - skeletal-set # failure in job https://hydra.nixos.org/build/233254711 at 2023-09-02
-  - skeletest # failure in job https://hydra.nixos.org/build/270083279 at 2024-08-31
   - skell # failure in job https://hydra.nixos.org/build/233245484 at 2023-09-02
   - skemmtun # failure in job https://hydra.nixos.org/build/233223893 at 2023-09-02
   - sketch-frp-copilot # copilot >=4.3 && <4.4,
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 6c2b389503a2..a155893599dc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -136,7 +136,6 @@ dont-distribute-packages:
  - atlassian-connect-core
  - atmos-dimensional-tf
  - atom-msp430
- - atomic-css
  - atomic-primops-foreign
  - atp
  - attenuation-profunctors
@@ -201,7 +200,6 @@ dont-distribute-packages:
  - Barracuda
  - base32-bytestring
  - baserock-schema
- - base_4_21_0_0
  - BASIC
  - basic
  - batchd
@@ -293,6 +291,7 @@ dont-distribute-packages:
  - blink1
  - blip
  - Blobs
+ - blockio
  - blogination
  - BlogLiterately-diagrams
  - bloxorz
@@ -747,7 +746,6 @@ dont-distribute-packages:
  - distribution-plot
  - dixi
  - dl-fedora
- - dl-fedora_2_0_1
  - dmenu-pkill
  - dmenu-pmount
  - dmenu-search
@@ -955,7 +953,6 @@ dont-distribute-packages:
  - FirstOrderTheory
  - fishfood
  - fix-parser-simple
- - fixed-generic
  - fixed-point-vector
  - fixed-point-vector-space
  - fixhs
@@ -1083,7 +1080,6 @@ dont-distribute-packages:
  - getemx
  - ghc-debugger
  - ghc-dump-util
- - ghc-experimental
  - ghc-imported-from
  - ghc-instances
  - ghc-mod
@@ -1099,6 +1095,7 @@ dont-distribute-packages:
  - git-fmt
  - git-gpush
  - git-object
+ - git-phoenix
  - git-remote-ipfs
  - git-sanity
  - gitdo
@@ -1114,6 +1111,7 @@ dont-distribute-packages:
  - glazier-react
  - glazier-react-examples
  - glazier-react-widget
+ - glean
  - GLFW-OGL
  - GLFW-task
  - global
@@ -1157,10 +1155,6 @@ dont-distribute-packages:
  - GPipe-TextureLoad
  - gps
  - gps2htmlReport
- - gpu-vulkan
- - gpu-vulkan-khr-surface
- - gpu-vulkan-khr-surface-glfw
- - gpu-vulkan-khr-swapchain
  - GPX
  - grab-form
  - graflog
@@ -1194,7 +1188,6 @@ dont-distribute-packages:
  - gridland
  - grisette
  - grisette-monad-coroutine
- - grisette_0_13_0_0
  - gross
  - groundhog-converters
  - groundhog-inspector
@@ -1563,6 +1556,7 @@ dont-distribute-packages:
  - hoppy-docs
  - hoppy-runtime
  - hoppy-std
+ - horde-ad
  - hotswap
  - hp2any-graph
  - hp2any-manager
@@ -1581,7 +1575,6 @@ dont-distribute-packages:
  - HPong
  - hpqtypes-effectful
  - hpqtypes-extras
- - hpqtypes-extras_1_18_0_0
  - hprotoc
  - hprotoc-fork
  - hps
@@ -1609,6 +1602,7 @@ dont-distribute-packages:
  - hs-ix
  - hs-profunctors
  - hs-sdl-term-emulator
+ - hs-tree-sitter
  - hs2ats
  - hs2dot
  - Hs2lib
@@ -1935,7 +1929,6 @@ dont-distribute-packages:
  - knit-haskell
  - koji-install
  - koji-tool
- - koji-tool_1_3
  - korfu
  - ks-test
  - kubernetes-client
@@ -1995,6 +1988,7 @@ dont-distribute-packages:
  - layered-state
  - layouting
  - lazy-hash-cache
+ - lazy-scope
  - lda
  - ldap-scim-bridge
  - ldapply
@@ -2203,7 +2197,6 @@ dont-distribute-packages:
  - Michelangelo
  - micro-gateway
  - microformats2-types
- - MicroHs
  - MicrosoftTranslator
  - midimory
  - mig-server
@@ -2613,6 +2606,7 @@ dont-distribute-packages:
  - pms-domain-service
  - pms-infra-cmdrun
  - pms-infra-procspawn
+ - pms-infra-serial
  - pms-infra-socket
  - pms-infra-watch
  - pms-infrastructure
@@ -2798,7 +2792,6 @@ dont-distribute-packages:
  - random-extras
  - random-hypergeometric
  - range-space
- - ranged-list_0_1_2_3
  - Ranka
  - rasa
  - rasa-example-config
@@ -3412,7 +3405,6 @@ dont-distribute-packages:
  - techlab
  - telegram-bot
  - telegram-raw-api
- - telescope
  - ten-lens
  - ten-unordered-containers
  - terminal-text
@@ -3461,7 +3453,6 @@ dont-distribute-packages:
  - toboggan
  - todos
  - toktok
- - toml-reader_0_3_0_0
  - tomlcheck
  - tonatona
  - tonatona-google-server-api
@@ -3537,7 +3528,6 @@ dont-distribute-packages:
  - type-sets
  - type-structure
  - type-sub-th
- - typecheck-plugin-nat-simple_0_1_0_11
  - TypeClass
  - typed-encoding-encoding
  - typed-gui
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 26fe60fec9cf..4b3a5663f0ae 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -29910,7 +29910,6 @@ self: {
       ];
       description = "A small compiler for Haskell";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "mhs";
     }
   ) { };
@@ -87565,7 +87564,6 @@ self: {
       ];
       description = "Type-safe, composable CSS utility functions. Inspired by Tailwindcss and Elm-UI";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -111107,6 +111105,7 @@ self: {
       doHaddock = false;
       description = "Perform batches of disk I/O operations";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -232972,7 +232971,6 @@ self: {
       ];
       description = "Fixed-point number build on generic integral number";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -266968,6 +266966,7 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Recover Git repositories from disk recovery tool output (photorec)";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "git-phoenix";
     }
   ) { };
@@ -270356,6 +270355,7 @@ self: {
           doHaddock = false;
           description = "A system for collecting, deriving and working with facts about source code";
           license = lib.licenses.bsd3;
+          hydraPlatforms = lib.platforms.none;
         }
       )
       {
@@ -277786,7 +277786,6 @@ self: {
       ];
       description = "Vulkan library";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -277914,7 +277913,6 @@ self: {
       ];
       description = "VK_KHR_surface extension of the Vulkan API";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -277959,7 +277957,6 @@ self: {
       ];
       description = "GLFW surface for Vulkan";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -278007,7 +278004,6 @@ self: {
       ];
       description = "VK_KHR_swapchain extension of the Vulkan API";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -337749,6 +337745,7 @@ self: {
       doHaddock = false;
       description = "Higher Order Reverse Derivatives Efficiently - Automatic Differentiation";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -344494,6 +344491,7 @@ self: {
       doHaddock = false;
       description = "High-level bindings for tree-sitter";
       license = lib.licenses.agpl3Only;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -408005,6 +408003,7 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Alternative lazy ByteString and ST-like IO Handle";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -519222,6 +519221,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "pms-infra-serial";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -609410,9 +609410,7 @@ self: {
       ];
       description = "Batteries-included, opinionated test framework";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "skeletest-preprocessor";
-      broken = true;
     }
   ) { };
 
@@ -655563,7 +655561,6 @@ self: {
       testToolDepends = [ skeletest ];
       description = "Astronomical Observations (FITS, ASDF, WCS, etc)";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
