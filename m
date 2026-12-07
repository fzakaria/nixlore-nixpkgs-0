From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remote-touchpad: 1.5.5 -> 1.5.6
Date: Mon, 07 Dec 2026 04:56:10 +0000
Message-ID: <598602.patch.7784439b33cd@nixpkgs.nixlore.dev>
In-Reply-To: <598602@nixpkgs.nixlore.dev>
References: <598602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598602/commits/7784439b33cd3db6624c3a7451c3ede509f269e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remote-touchpad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/remote-touchpad/package.nix b/pkgs/by-name/re/remote-touchpad/package.nix
index 50ebae5cce7e..e6747fa76102 100644
--- a/pkgs/by-name/re/remote-touchpad/package.nix
+++ b/pkgs/by-name/re/remote-touchpad/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "remote-touchpad";
-  version = "1.5.5";
+  version = "1.5.6";
 
   src = fetchFromGitHub {
     owner = "unrud";
     repo = "remote-touchpad";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-uCrvVbpFPu7m+1jjYjQPy7iJ1zpqz5YuvO3gbHqBgOo=";
+    sha256 = "sha256-kQg0dwWqvR5MTxIVw/2VXnL4JqNx1JHU9ec0o7hnwBs=";
   };
 
   buildInputs = [
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
   ];
   tags = [ "portal,x11" ];
 
-  vendorHash = "sha256-M2VhhU5+iyqtMaN7Qt9SAdiEe77bdkW4sZELqwcXF5g=";
+  vendorHash = "sha256-cCfIdWvSWFddaF1k8tpXsB1l2hwJ0kyfnpZBPcf6aDM=";
 
   meta = {
     description = "Control mouse and keyboard from the web browser of a smartphone";
