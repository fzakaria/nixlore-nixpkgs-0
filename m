From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macos-defaults: 0.2.0 -> 0.3.0
Date: Sat, 26 Sep 2026 19:41:18 +0000
Message-ID: <567229.patch.71fa691f40c2@nixpkgs.nixlore.dev>
In-Reply-To: <567229@nixpkgs.nixlore.dev>
References: <567229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567229/commits/71fa691f40c2409e21940f36106c5ad8395c3c56
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macos-defaults/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/macos-defaults/package.nix b/pkgs/by-name/ma/macos-defaults/package.nix
index f78d51984d16..e0a81b8a1118 100644
--- a/pkgs/by-name/ma/macos-defaults/package.nix
+++ b/pkgs/by-name/ma/macos-defaults/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "macos-defaults";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "dsully";
     repo = "macos-defaults";
     tag = finalAttrs.version;
-    hash = "sha256-dSZjMuw7ott0dgiYo0rqekEvScmrX6iG7xHaPAgo1/E=";
+    hash = "sha256-SIar0QceNQs2tEYIcwwG2u+2Aq3IieOm4sIEX6hXilk=";
   };
 
-  cargoHash = "sha256-xSg6WAkFPS8B1G4WqMW77egCMmOEo3rK2EKcrDYaBjA=";
+  cargoHash = "sha256-0jB9lpguS40n1CrfJsnyZQvfnprC8pCx27xu1RRjaqI=";
 
   checkFlags = [
     # accesses home dir
