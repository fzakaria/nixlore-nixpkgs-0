From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darkplaces: unstable-2022-05-10 -> 20140513-unstable-2026-01-22
Date: Sat, 04 Apr 2026 11:58:36 +0000
Message-ID: <506587.patch.ae83f2f2a481@nixpkgs.nixlore.dev>
In-Reply-To: <506587@nixpkgs.nixlore.dev>
References: <506587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506587/commits/ae83f2f2a48144aaa5a3bfc0578ebf3f2698d354
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/da/darkplaces/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/darkplaces/package.nix b/pkgs/by-name/da/darkplaces/package.nix
index f970515af9c8..66181890271c 100644
--- a/pkgs/by-name/da/darkplaces/package.nix
+++ b/pkgs/by-name/da/darkplaces/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation {
   pname = "darkplaces";
-  version = "unstable-2022-05-10";
+  version = "20140513-unstable-2026-01-22";
 
   src = fetchFromGitHub {
     owner = "DarkPlacesEngine";
     repo = "darkplaces";
-    rev = "f16954a9d40168253ac5d9890dabcf7dbd266cd9";
-    hash = "sha256-5KsUcgHbuzFUE6LcclqI8VPSFbXZzBnxzOBB9Kf8krI=";
+    rev = "d93f9c4292039354a2b8d40d11bc386891e55fe5";
+    hash = "sha256-/xbQhQZveRCSnotZz3Wbw+9VwNC+kqoEJ7GuNZTpkLA=";
   };
 
   buildInputs = [
