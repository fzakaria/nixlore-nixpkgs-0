From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googlesans-code: 6.000 -> 6.001
Date: Sat, 27 Sep 2025 04:43:43 +0000
Message-ID: <446540.patch.f433e8c4ed87@nixpkgs.nixlore.dev>
In-Reply-To: <446540@nixpkgs.nixlore.dev>
References: <446540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446540/commits/f433e8c4ed87aaa66128931f54e9d7e47e566ec6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/googlesans-code/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/googlesans-code/package.nix b/pkgs/by-name/go/googlesans-code/package.nix
index 2ac93cc688d7..d57ff08f2d2a 100644
--- a/pkgs/by-name/go/googlesans-code/package.nix
+++ b/pkgs/by-name/go/googlesans-code/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "googlesans-code";
-  version = "6.000";
+  version = "6.001";
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "googlesans-code";
     tag = "v${version}";
-    hash = "sha256-FPpxJGsx1uAen2QKhJmVBpFIlQk3ObieeZdrWIAR+oQ=";
+    hash = "sha256-ScFx+uty9x+VTWxw7NJm3M7AYr0C00bdSnJJmFW3Jy0=";
   };
 
   nativeBuildInputs = [
