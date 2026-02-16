From: "daskladas" <xvzrsm@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixmate: 0.7.2 -> 0.7.3
Date: Mon, 16 Feb 2026 17:26:19 +0000
Message-ID: <491102.patch.81eacb1e381d@nixpkgs.nixlore.dev>
In-Reply-To: <491102@nixpkgs.nixlore.dev>
References: <491102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491102/commits/81eacb1e381de81e65da0c99bf03ac791d438335
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixmate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixmate/package.nix b/pkgs/by-name/ni/nixmate/package.nix
index 7048a1e54164..6c3d149f70b0 100644
--- a/pkgs/by-name/ni/nixmate/package.nix
+++ b/pkgs/by-name/ni/nixmate/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nixmate";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "daskladas";
     repo = "nixmate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Buabxhaq9P1u2zqRMGnFnCZczrxENa/Ux//F5wHkb1U=";
+    hash = "sha256-w9qE5zZ8mEHPbR84OuJoFWFvmMuKpvq/ANwyDUEvbPo=";
   };
 
-  cargoHash = "sha256-c11NRt6qBNhj6JQeI7/80aYzuCY36ApsUWVnbRH7rRU=";
+  cargoHash = "sha256-87Q64EURBJJjW49sTB/qQB8dCZDq1PGyqI4fKYwR8yI=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
