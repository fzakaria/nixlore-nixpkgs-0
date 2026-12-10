From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obfs4: 0.10.0 -> 0.10.1
Date: Thu, 10 Dec 2026 19:07:54 +0000
Message-ID: <600462.patch.0bc75ee99149@nixpkgs.nixlore.dev>
In-Reply-To: <600462@nixpkgs.nixlore.dev>
References: <600462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600462/commits/0bc75ee991493e981cc589f7135d77ac6d43e098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obfs4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obfs4/package.nix b/pkgs/by-name/ob/obfs4/package.nix
index f94ffc544536..042aff23909e 100644
--- a/pkgs/by-name/ob/obfs4/package.nix
+++ b/pkgs/by-name/ob/obfs4/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "obfs4";
-  version = "0.10.0";
+  version = "0.10.1";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     # will collide with lyrebird Gtk3 program.
     repo = "lyrebird";
     tag = finalAttrs.version;
-    hash = "sha256-E8rGC2vAc40tkKxa2+sgFcuEFGkhDpnXNkqFwDpy3Mw=";
+    hash = "sha256-7nk904it7H+jFe3xdFnV7vGCCY79Z2dE5UMtiBLUWYI=";
   };
 
-  vendorHash = "sha256-deeA38W+0ffSy4mtRRe+NtirCaLGHfOVjkFH5YTmzus=";
+  vendorHash = "sha256-6psAXTrp1k8Su32VP9xuvE62fc8VlkFHM3JB8lRCNf0=";
 
   ldflags = [
     "-s"
