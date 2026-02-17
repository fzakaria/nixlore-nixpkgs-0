From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syspower: 0-unstable-2024-12-10 -> 0-unstable-2025-12-31
Date: Tue, 17 Feb 2026 18:06:08 +0000
Message-ID: <491456.patch.d1cca3e0b164@nixpkgs.nixlore.dev>
In-Reply-To: <491456@nixpkgs.nixlore.dev>
References: <491456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491456/commits/d1cca3e0b164bd0a89a8b04d681dd6f901291d08
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syspower/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
index 918cf4d9a830..20cd7c65e302 100644
--- a/pkgs/by-name/sy/syspower/package.nix
+++ b/pkgs/by-name/sy/syspower/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation {
   pname = "syspower";
-  version = "0-unstable-2024-12-10";
+  version = "0-unstable-2025-12-31";
 
   src = fetchFromGitHub {
     owner = "System64fumo";
     repo = "syspower";
-    rev = "323332b4d97a30360455682194ed35868fcbaf71";
-    hash = "sha256-obL9XUf8kONBWZoyrPvN1PWmEyQx8vMsl6KIneSjkGM=";
+    rev = "1a74a7895a02363dfcc23bb43cd3f7d7d8ad3320";
+    hash = "sha256-gLkjyhLA0QDG/89uTp32VEoOlTGaDjqZm1aLy+X36qw=";
   };
 
   buildInputs = [
