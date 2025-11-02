From: "lwb" <lwb-2021@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantum-driver: 1.1.123 -> 1.1.167
Date: Sun, 02 Nov 2025 04:24:00 +0000
Message-ID: <457709.patch.fa3a95c21c93@nixpkgs.nixlore.dev>
In-Reply-To: <457709@nixpkgs.nixlore.dev>
References: <457709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457709/commits/fa3a95c21c93be4a0938c44040d35b46da2b05a6
X-GitHub-Login: lwb-2021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pantum-driver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pantum-driver/package.nix b/pkgs/by-name/pa/pantum-driver/package.nix
index a2dc7a2d3b8f..e08e0dbeade9 100644
--- a/pkgs/by-name/pa/pantum-driver/package.nix
+++ b/pkgs/by-name/pa/pantum-driver/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "pantum-driver";
-  version = "1.1.123";
+  version = "1.1.167";
 
   src = fetchzip {
-    url = "https://github.com/ArticExploit/pantum-driver/releases/download/${version}/Pantum.Ubuntu.Driver.V${
+    url = "https://github.com/osguot/pantum-universal-driver/releases/download/release/Pantum.Linux.Driver.V${
       builtins.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "sha256-TUk6CTnWlSvyG8MOpDRhg/eblAo6X/MDUFOiWuOuro0=";
+    hash = "sha256-0RyCgU00ZwGwcUhCkod971noVB7G10xnbH64/AdIFMA=";
   };
 
   buildInputs = [
