From: "june" <me@koi.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julec: 0.2.1 -> 0.2.2
Date: Fri, 05 Jun 2026 13:24:57 +0000
Message-ID: <528422.patch.986271ec2061@nixpkgs.nixlore.dev>
In-Reply-To: <528422@nixpkgs.nixlore.dev>
References: <528422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528422/commits/986271ec2061c40e8a2498ee481f5b873e23a272
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/julec/package.nix   | 9 ++++-----
 pkgs/by-name/ju/juledoc/package.nix | 4 ++--
 pkgs/by-name/ju/julefmt/package.nix | 4 ++--
 3 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ju/julec/package.nix b/pkgs/by-name/ju/julec/package.nix
index 0d9449dd0b44..bad43ba7d257 100644
--- a/pkgs/by-name/ju/julec/package.nix
+++ b/pkgs/by-name/ju/julec/package.nix
@@ -22,23 +22,22 @@ let
 in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "julec";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "julelang";
     repo = "jule";
     tag = "jule${finalAttrs.version}";
     name = "jule-${finalAttrs.version}";
-    hash = "sha256-zfFsWP1nFvyzIqtf/nG4itpKxy6ZZjb3gGC3LwLVGPk=";
+    hash = "sha256-m+IJiTNOrOzx/3e67r/yWOjGRRyOy5TWHhjFZXaMOsc=";
   };
 
   irSrc = fetchFromGitHub {
     owner = "julelang";
     repo = "julec-ir";
-    # revision determined by the upstream commit hash
-    rev = "5de197f9041dbc61b1d97ed4e3b84c0f667014f8";
+    tag = "jule${finalAttrs.version}";
     name = "jule-ir-${finalAttrs.version}";
-    hash = "sha256-PMAFXLXa3wS0+TWEU2bjlw5UzOmAx8ittQzuExhrWDM=";
+    hash = "sha256-UclKaxIBW1dqCz2Rk0If7EV3P7XrtUpKuR4ROPWw2Ao=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/by-name/ju/juledoc/package.nix b/pkgs/by-name/ju/juledoc/package.nix
index ad8554254849..b7e4abfc941e 100644
--- a/pkgs/by-name/ju/juledoc/package.nix
+++ b/pkgs/by-name/ju/juledoc/package.nix
@@ -12,8 +12,8 @@ clangStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "julelang";
     repo = "juledoc";
-    rev = "d6ba549aeb82ea224e2cf07e0f0f3a2448dbd9db";
-    hash = "sha256-3n9VOoXIFEI9V6fzSD75PdwkijXruC7qWClOUlWd52I=";
+    rev = "8504254a30d04a403c1b3ac788b62491233421e5";
+    hash = "sha256-L8Oh2u35hraJYHimxJbBqro7iVh1a7MbVuqtujgb7c8=";
   };
 
   nativeBuildInputs = [ julec.hook ];
diff --git a/pkgs/by-name/ju/julefmt/package.nix b/pkgs/by-name/ju/julefmt/package.nix
index 05e619ff982c..ef69c37c026c 100644
--- a/pkgs/by-name/ju/julefmt/package.nix
+++ b/pkgs/by-name/ju/julefmt/package.nix
@@ -12,8 +12,8 @@ clangStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "julelang";
     repo = "julefmt";
-    rev = "6bd55e31ebba393c973017332502a548ea0f402c";
-    hash = "sha256-j8V5L4j4qaApJixsEo10Qv58IHcU54hnpL8uD+T0C0M=";
+    rev = "7ac9b383013d13a03bc06f90f0b86f4fca11a4a8";
+    hash = "sha256-q90B0rYaUN/gQ3TUNcPS+SqIQefam1Qmzx6jUBe+c0g=";
   };
 
   nativeBuildInputs = [ julec.hook ];
