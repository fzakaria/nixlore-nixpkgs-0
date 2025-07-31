From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globalplatform: 2.4.0-unstable-2025-03-23 -> 2.4.2
Date: Thu, 31 Jul 2025 21:49:40 +0000
Message-ID: <429960.patch.7ee1cae226bd@nixpkgs.nixlore.dev>
In-Reply-To: <429960@nixpkgs.nixlore.dev>
References: <429960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429960/commits/7ee1cae226bd6f4345b2b4a25adcf8a2f673dc97
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kaoh/globalplatform/releases/tag/2.4.1 (yanked due to unit test failures: https://github.com/kaoh/globalplatform/issues/105)
https://github.com/kaoh/globalplatform/releases/tag/2.4.2
---
 pkgs/by-name/gl/globalplatform/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
index 1cc8925584a1..a175bf533969 100644
--- a/pkgs/by-name/gl/globalplatform/package.nix
+++ b/pkgs/by-name/gl/globalplatform/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "globalplatform";
-  version = "2.4.0-unstable-2025-03-23";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "kaoh";
     repo = "globalplatform";
-    rev = "0f970751c5d9e8a7030f897ca2d1b86d0eeba4c2";
-    sha256 = "sha256-H/muc/gY5glXPWKj75fHi6+1DAP91YGAUefdQkX9nfk=";
+    tag = finalAttrs.version;
+    sha256 = "sha256-ikhncinibeQjcpYstduYhWS/bvwRah6+wrWF9kutSOI=";
   };
 
   nativeBuildInputs = [
