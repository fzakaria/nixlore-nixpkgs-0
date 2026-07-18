From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unicode-segmentation-rs: 0.3.3 -> 1.0.1
Date: Sat, 18 Jul 2026 06:04:52 +0000
Message-ID: <543131.patch.dd1e31c39e7b@nixpkgs.nixlore.dev>
In-Reply-To: <543131@nixpkgs.nixlore.dev>
References: <543131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543131/commits/dd1e31c39e7b04e672996ee1a17058c9aee81528
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unicode-segmentation-rs/default.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unicode-segmentation-rs/default.nix b/pkgs/development/python-modules/unicode-segmentation-rs/default.nix
index b1b1b6a43ddb..2d706b26c4b7 100644
--- a/pkgs/development/python-modules/unicode-segmentation-rs/default.nix
+++ b/pkgs/development/python-modules/unicode-segmentation-rs/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unicode-segmentation-rs";
-  version = "0.3.3";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "WeblateOrg";
     repo = "unicode-segmentation-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GJj6+ppNYjwN9gmFAerr7UTZCAvF31wSr9xnXidEdWs=";
+    hash = "sha256-7eRs7NkCYK2tp/1VuuaLoX0ngKumSdTSt3kGIuuSq3s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
       version
       src
       ;
-    hash = "sha256-Uc9AlwOImk8UpwSq1r92APCWsrwJyI8WFUtqpgWkXE4=";
+    hash = "sha256-2ymuF7J2hquRFS60B7J1HyMzcE6hJo9WukOfmB2Wtos=";
   };
 
   nativeBuildInputs = [
