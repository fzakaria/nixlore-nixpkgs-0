From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop mbode
Date: Wed, 21 Oct 2026 23:18:34 +0000
Message-ID: <577104.patch.a64ef16f00c2@nixpkgs.nixlore.dev>
In-Reply-To: <577104@nixpkgs.nixlore.dev>
References: <577104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577104/commits/a64ef16f00c2931f29d8f4c186b0f4ef46935a4a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2018, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/by-name/aw/aws-rotate-key/package.nix                  | 2 +-
 pkgs/by-name/cl/click/package.nix                           | 2 +-
 pkgs/by-name/do/doitlive/package.nix                        | 2 +-
 pkgs/by-name/fl/flink/package.nix                           | 5 +----
 pkgs/by-name/ko/kontemplate/package.nix                     | 5 +----
 pkgs/by-name/st/stern/package.nix                           | 5 +----
 pkgs/by-name/te/terraform-landscape/package.nix             | 5 +----
 pkgs/by-name/ve/velero/package.nix                          | 4 +---
 .../development/python-modules/click-completion/default.nix | 2 +-
 .../development/python-modules/click-didyoumean/default.nix | 2 +-
 pkgs/development/python-modules/shellingham/default.nix     | 2 +-
 12 files changed, 11 insertions(+), 31 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..4085670f4e89 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18739,12 +18739,6 @@
     githubId = 14008591;
     name = "Mack Binns";
   };
-  mbode = {
-    email = "maxbode@gmail.com";
-    github = "mbode";
-    githubId = 9051309;
-    name = "Maximilian Bode";
-  };
   mBornand = {
     email = "dev.mbornand@systemb.ch";
     github = "mBornand";
diff --git a/pkgs/by-name/aw/aws-rotate-key/package.nix b/pkgs/by-name/aw/aws-rotate-key/package.nix
index aad03a7e5992..a4096358c0ab 100644
--- a/pkgs/by-name/aw/aws-rotate-key/package.nix
+++ b/pkgs/by-name/aw/aws-rotate-key/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     description = "Easily rotate your AWS key";
     homepage = "https://github.com/stefansundin/aws-rotate-key";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.mbode ];
+    maintainers = [ ];
     mainProgram = "aws-rotate-key";
   };
 })
diff --git a/pkgs/by-name/cl/click/package.nix b/pkgs/by-name/cl/click/package.nix
index 1afd7f01f9a9..0c5afae7ea23 100644
--- a/pkgs/by-name/cl/click/package.nix
+++ b/pkgs/by-name/cl/click/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command Line Interactive Controller for Kubernetes";
     homepage = "https://github.com/databricks/click";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.mbode ];
+    maintainers = [ ];
     mainProgram = "click";
   };
 })
diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
index cb2327b2391e..8bc83131eb96 100644
--- a/pkgs/by-name/do/doitlive/package.nix
+++ b/pkgs/by-name/do/doitlive/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/sloria/doitlive";
     changelog = "https://github.com/sloria/doitlive/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mbode ];
+    maintainers = [ ];
     mainProgram = "doitlive";
   };
 })
diff --git a/pkgs/by-name/fl/flink/package.nix b/pkgs/by-name/fl/flink/package.nix
index ac711253363f..beee89cb9f1e 100644
--- a/pkgs/by-name/fl/flink/package.nix
+++ b/pkgs/by-name/fl/flink/package.nix
@@ -41,9 +41,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      mbode
-      autophagy
-    ];
+    maintainers = with lib.maintainers; [ autophagy ];
   };
 }
diff --git a/pkgs/by-name/ko/kontemplate/package.nix b/pkgs/by-name/ko/kontemplate/package.nix
index 80fcc9a45ea1..23dc64d46daf 100644
--- a/pkgs/by-name/ko/kontemplate/package.nix
+++ b/pkgs/by-name/ko/kontemplate/package.nix
@@ -22,10 +22,7 @@ buildGoModule {
     mainProgram = "kontemplate";
     homepage = "https://code.tvl.fyi/about/ops/kontemplate";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      mbode
-      tazjin
-    ];
+    maintainers = with lib.maintainers; [ tazjin ];
     platforms = lib.platforms.unix;
 
     longDescription = ''
diff --git a/pkgs/by-name/st/stern/package.nix b/pkgs/by-name/st/stern/package.nix
index 0068ba15063a..a7f539adeb81 100644
--- a/pkgs/by-name/st/stern/package.nix
+++ b/pkgs/by-name/st/stern/package.nix
@@ -53,9 +53,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/stern/stern";
     license = lib.licenses.asl20;
     mainProgram = "stern";
-    maintainers = with lib.maintainers; [
-      mbode
-      preisschild
-    ];
+    maintainers = with lib.maintainers; [ preisschild ];
   };
 })
diff --git a/pkgs/by-name/te/terraform-landscape/package.nix b/pkgs/by-name/te/terraform-landscape/package.nix
index e2011a59fa9d..152f4bd42e76 100644
--- a/pkgs/by-name/te/terraform-landscape/package.nix
+++ b/pkgs/by-name/te/terraform-landscape/package.nix
@@ -16,10 +16,7 @@ bundlerApp {
     description = "Improve Terraform's plan output to be easier to read and understand";
     homepage = "https://github.com/coinbase/terraform-landscape";
     license = with lib.licenses; asl20;
-    maintainers = with lib.maintainers; [
-      mbode
-      nicknovitski
-    ];
+    maintainers = with lib.maintainers; [ nicknovitski ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/ve/velero/package.nix b/pkgs/by-name/ve/velero/package.nix
index c68e101b0fc3..0f927fec3cc3 100644
--- a/pkgs/by-name/ve/velero/package.nix
+++ b/pkgs/by-name/ve/velero/package.nix
@@ -53,8 +53,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://velero.io/";
     changelog = "https://github.com/velero-io/velero/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      mbode
-    ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/click-completion/default.nix b/pkgs/development/python-modules/click-completion/default.nix
index 73e077d49377..36a3cfcb5d6b 100644
--- a/pkgs/development/python-modules/click-completion/default.nix
+++ b/pkgs/development/python-modules/click-completion/default.nix
@@ -42,6 +42,6 @@ buildPythonPackage (finalAttrs: {
     description = "Add or enhance bash, fish, zsh and powershell completion in Click";
     homepage = "https://github.com/click-contrib/click-completion";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mbode ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/click-didyoumean/default.nix b/pkgs/development/python-modules/click-didyoumean/default.nix
index 4e294e5ab787..c6c460d95c47 100644
--- a/pkgs/development/python-modules/click-didyoumean/default.nix
+++ b/pkgs/development/python-modules/click-didyoumean/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Enable git-like did-you-mean feature in click";
     homepage = "https://github.com/click-contrib/click-didyoumean";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mbode ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/shellingham/default.nix b/pkgs/development/python-modules/shellingham/default.nix
index 5731146598cf..83903323ad39 100644
--- a/pkgs/development/python-modules/shellingham/default.nix
+++ b/pkgs/development/python-modules/shellingham/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/sarugaku/shellingham";
     changelog = "https://github.com/sarugaku/shellingham/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ mbode ];
+    maintainers = [ ];
   };
 })
