From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googlesans-code: 6.001 -> 7.000
Date: Mon, 13 Apr 2026 20:11:18 +0000
Message-ID: <509709.patch.8f697ee7bcdb@nixpkgs.nixlore.dev>
In-Reply-To: <509709@nixpkgs.nixlore.dev>
References: <509709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509709/commits/8f697ee7bcdb87889018f3cb76bc024952a1f529
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/googlesans-code/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/googlesans-code/package.nix b/pkgs/by-name/go/googlesans-code/package.nix
index ab563051321a..045dd06334c8 100644
--- a/pkgs/by-name/go/googlesans-code/package.nix
+++ b/pkgs/by-name/go/googlesans-code/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "googlesans-code";
-  version = "6.001";
+  version = "7.000";
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "googlesans-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ScFx+uty9x+VTWxw7NJm3M7AYr0C00bdSnJJmFW3Jy0=";
+    hash = "sha256-XjsjBMCA1RraXhQiNq/D0mb//VnRKOWl1X4XpGzifNA=";
   };
 
   nativeBuildInputs = [
