From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2026-02-06 -> 0.4.0-unstable-2026-02-15
Date: Mon, 16 Feb 2026 21:32:09 +0000
Message-ID: <491168.patch.829820ba8a54@nixpkgs.nixlore.dev>
In-Reply-To: <491168@nixpkgs.nixlore.dev>
References: <491168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491168/commits/829820ba8a545dfb6dd2304991aacd5803ed7724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index b05cb3f10465..3a00a79ba3f2 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2026-02-06";
+  version = "0.4.0-unstable-2026-02-15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "450cf8a7a126419400eb3b271e4e22f7a8ada1ec";
-    hash = "sha256-UjLVYLd+OjDPoSBSSQQuh5eXn+7Hq5BFXnoy/PuaUsI=";
+    rev = "304236906f680ab9d2d951d33f9eabd343448a88";
+    hash = "sha256-tVwby2gpnfzsKzCUdCZbSbxmbxRmjnm4ek/S5n3Gk5U=";
   };
 
   nativeBuildInputs = [
