From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kupfer: 327 -> 328
Date: Tue, 26 Aug 2025 14:49:19 +0000
Message-ID: <437134.patch.a078ccf5f3ca@nixpkgs.nixlore.dev>
In-Reply-To: <437134@nixpkgs.nixlore.dev>
References: <437134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437134/commits/a078ccf5f3cafeaa039dc755f52628d4b809f157
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kupfer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kupfer/package.nix b/pkgs/by-name/ku/kupfer/package.nix
index bbd12887f075..9de95c5fa487 100644
--- a/pkgs/by-name/ku/kupfer/package.nix
+++ b/pkgs/by-name/ku/kupfer/package.nix
@@ -20,13 +20,13 @@ with python3Packages;
 
 buildPythonApplication rec {
   pname = "kupfer";
-  version = "327";
+  version = "328";
 
   format = "other";
 
   src = fetchurl {
     url = "https://github.com/kupferlauncher/kupfer/releases/download/v${version}/kupfer-v${version}.tar.xz";
-    sha256 = "sha256-F5ScSfD/LwpSOAAqTN0WX5yFhoz23DYfeCC+KuvixYM=";
+    sha256 = "sha256-1oPvcho54uXCvov4eTZTjObL0EecimfxVOxl+bOU6do=";
   };
 
   nativeBuildInputs = [
