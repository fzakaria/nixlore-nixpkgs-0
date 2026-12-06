From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terser: 5.51.2 -> 5.51.4
Date: Sun, 06 Dec 2026 01:03:48 +0000
Message-ID: <598153.patch.6e687660c270@nixpkgs.nixlore.dev>
In-Reply-To: <598153@nixpkgs.nixlore.dev>
References: <598153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598153/commits/6e687660c270b3082eaf08575c7cbd87d1baff3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terser/package.nix b/pkgs/by-name/te/terser/package.nix
index 4e64438c6395..678a01d8d067 100644
--- a/pkgs/by-name/te/terser/package.nix
+++ b/pkgs/by-name/te/terser/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "terser";
-  version = "5.51.2";
+  version = "5.51.4";
 
   src = fetchFromGitHub {
     owner = "terser";
     repo = "terser";
     rev = "v${version}";
-    hash = "sha256-6TLm5k5fXPokTCa9ZbXVtlGp12Xfg2eKsAMm2HLH7Qs=";
+    hash = "sha256-uLLkKWy5hIyqc3LH6gdF19ouFXkT7MoxQY53PsM8v8g=";
   };
 
-  npmDepsHash = "sha256-j8wQy2Tk7Rh8jjv6g3MYirWrjKthpV16A5pr5Jt/rwo=";
+  npmDepsHash = "sha256-X2pJLS0VLK5j2MYjD20SXl9TVxeI2icJwsrTEO5OYVo=";
 
   meta = {
     description = "JavaScript parser, mangler and compressor toolkit for ES6+";
