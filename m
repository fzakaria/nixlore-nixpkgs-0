From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wildergarden-maim: 1.1.1-unstable-2025-12-17 -> 1.1.1-unstable-2026-07-23
Date: Mon, 03 Aug 2026 23:29:02 +0000
Message-ID: <548966.patch.9d84f5b34d48@nixpkgs.nixlore.dev>
In-Reply-To: <548966@nixpkgs.nixlore.dev>
References: <548966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548966/commits/9d84f5b34d483972b9d706d5c273a3c7e148cc1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wildergarden-maim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wildergarden-maim/package.nix b/pkgs/by-name/wi/wildergarden-maim/package.nix
index 54bc00f569ed..7d7e9aa1367d 100644
--- a/pkgs/by-name/wi/wildergarden-maim/package.nix
+++ b/pkgs/by-name/wi/wildergarden-maim/package.nix
@@ -28,7 +28,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   name = "wildergarden-maim";
-  version = "1.1.1-unstable-2025-12-17";
+  version = "1.1.1-unstable-2026-07-23";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -36,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ArdenButterfield";
     repo = "Maim";
-    rev = "181fe240ff99b446858f054074f8241401304e84";
-    hash = "sha256-Ht8Mj8nViXyQm/uHabSxYG1RuJj60MEsCJmISSrn6x0=";
+    rev = "985ed209436d02fb9f805ec983f4ab2c1c37d40a";
+    hash = "sha256-Cmxo74H0DDolHhlsnn+rxawsbtjz+FtfzSWBi7DEcuo=";
     fetchSubmodules = true;
   };
 
