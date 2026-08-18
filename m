From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] editline: 1.17.1-unstable-2025-05-24 -> 2.1.0
Date: Tue, 18 Aug 2026 10:52:35 +0000
Message-ID: <553875.patch.9eb9e42569df@nixpkgs.nixlore.dev>
In-Reply-To: <553875@nixpkgs.nixlore.dev>
References: <553875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553875/commits/9eb9e42569dff62c9618b11732839283023dcabf
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index 9a46aa80f8ea..0bb8e9d5f367 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -16,12 +16,12 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "editline";
-  version = "1.17.1-unstable-2025-05-24";
+  version = "2.1.0";
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "editline";
-    rev = "f735e4d1d566cac3caa4a5e248179d07f0babefd";
-    sha256 = "sha256-MUXxSmhpQd8CZdGGC6Ln9eci85E+GBhlNk28VHUvjaU=";
+    rev = finalAttrs.version;
+    sha256 = "sha256-elREUDoHseXQzq0vXw6scz+FbyIgrt8BOrL1Qk5wOfE=";
   };
 
   configureFlags = [
