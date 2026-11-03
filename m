From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: 0.64.1 -> 0.64.3
Date: Tue, 03 Nov 2026 10:54:46 +0000
Message-ID: <582636.patch.d5e02b31650d@nixpkgs.nixlore.dev>
In-Reply-To: <582636@nixpkgs.nixlore.dev>
References: <582636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582636/commits/d5e02b31650dc5a1262383febd285541bacea8b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 00490e09b37c..302addb55b17 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.64.1";
+  version = "0.64.3";
   __structuredAttrs = true;
 
   # Prefer repository rather than crate here
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-LO6l6oJ1mU0oo5kDIJlOk9QEH5i2vyAdkaAkol2NITk=";
+    hash = "sha256-F5hsWyApk/a3rTHZqUF8gGxOsu8b1pJKiUwfdC6uG9w=";
   };
 
-  cargoHash = "sha256-oz7Y31PncII6J/XoKHwmvhvvX5F7lBHRBpwxfV9zI6g=";
+  cargoHash = "sha256-Q9U6HrRd/uv7VipV7hZkKHBt0ERDBpqMj7IW9nIMP4g=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
