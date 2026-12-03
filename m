From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redumper: 775 -> 778
Date: Thu, 03 Dec 2026 10:34:23 +0000
Message-ID: <597018.patch.d9c6d1737f36@nixpkgs.nixlore.dev>
In-Reply-To: <597018@nixpkgs.nixlore.dev>
References: <597018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597018/commits/d9c6d1737f363f9bdb3bdc5734f5cd24e73edfbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index b3a0e0d68774..e9fbd55010e3 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -12,7 +12,7 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "775";
+  version = "778";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-0fX1Eph5EYAzQJJVQR2B+C1aUnFB3AUtqwZ/BVxwrG4=";
+    hash = "sha256-+jpi2g7oHJqQrgKFB8Nk1nTvsqrQzvcPAKus61wf6r4=";
   };
 
   nativeBuildInputs = [
