From: "Hongbo" <hehongbo@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.oxenstored: 25.3.0 -> 26.1.0
Date: Thu, 10 Dec 2026 12:02:58 +0000
Message-ID: <600316.patch.565a3e97fcd9@nixpkgs.nixlore.dev>
In-Reply-To: <600316@nixpkgs.nixlore.dev>
References: <600316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600316/commits/565a3e97fcd9a759884df0b753655b2938a3d9cd
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hongbo <hehongbo@mail.com>
---
 pkgs/development/ocaml-modules/oxenstored/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/oxenstored/default.nix b/pkgs/development/ocaml-modules/oxenstored/default.nix
index 7fc8fbd44672..4d351a08af5d 100644
--- a/pkgs/development/ocaml-modules/oxenstored/default.nix
+++ b/pkgs/development/ocaml-modules/oxenstored/default.nix
@@ -12,7 +12,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "oxenstored";
-  version = "25.3.0";
+  version = "26.1.0";
 
   minimalOCamlVersion = "4.13";
 
@@ -25,7 +25,7 @@ buildDunePackage (finalAttrs: {
     owner = "xapi-project";
     repo = "oxenstored";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+JXgVO6m63sPzVTwpq/ztDBx/x/g5vtU1Xbcd+t5ons=";
+    hash = "sha256-G3MQnb5z/B3vUtr9dxBdG264iqSBPT0/J2mWhptbfy8=";
   };
 
   patches = [
