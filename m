From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tkmm: rename pname, update description
Date: Thu, 26 Nov 2026 20:16:29 +0000
Message-ID: <593813.patch.e17dd4fb0174@nixpkgs.nixlore.dev>
In-Reply-To: <593813@nixpkgs.nixlore.dev>
References: <593813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593813/commits/e17dd4fb017495e58eac1880765b622572805b56
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkmm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index f3f96baeee4d..0050e1f1020d 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -12,7 +12,7 @@
   writableTmpDirAsHomeHook,
 }:
 buildDotnetModule (finalAttrs: {
-  pname = "Tkmm";
+  pname = "tkmm";
   version = "2.2.2";
 
   src = fetchFromGitHub {
@@ -94,7 +94,7 @@ buildDotnetModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Tears of the Kingdom Mod Manager, a mod merger and manager for TotK";
+    description = "Mod merger and manager for Tears of the Kingdom";
     homepage = "https://tkmm.org/";
     license = lib.licenses.mit;
     mainProgram = "Tkmm";
