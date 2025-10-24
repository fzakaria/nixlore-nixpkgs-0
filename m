From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2025-10-14 -> 0.4.0-unstable-2025-10-23
Date: Fri, 24 Oct 2025 11:42:39 +0000
Message-ID: <455212.patch.fcbd89601452@nixpkgs.nixlore.dev>
In-Reply-To: <455212@nixpkgs.nixlore.dev>
References: <455212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455212/commits/fcbd896014528070a8a597606d2d3a23d523485a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 25f2d3ce8076..dcdc2a67546c 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2025-10-14";
+  version = "0.4.0-unstable-2025-10-23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "1e7dd4b2b83980dba5020b3787fa4c3f4dc5b68a";
-    hash = "sha256-zzkppK0B1udSODKwLOJtE0kEQVLWD9xMhNvnH0wzoK0=";
+    rev = "8116c3782a6b6b7112cc372f0b423853d3645f5a";
+    hash = "sha256-64QKsdNL5HcjYHMH1H03Nm5PqH5ypkpeX9uqN2GdnuI=";
   };
 
   nativeBuildInputs = [
