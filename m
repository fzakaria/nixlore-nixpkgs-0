From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toybox: 0.8.14 -> 0.8.15
Date: Wed, 07 Oct 2026 12:40:19 +0000
Message-ID: <571304.patch.33ded94dff60@nixpkgs.nixlore.dev>
In-Reply-To: <571304@nixpkgs.nixlore.dev>
References: <571304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571304/commits/33ded94dff60d7b94592e1146224881b50a83f87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toybox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toybox/package.nix b/pkgs/by-name/to/toybox/package.nix
index cf2f773ca962..23ed817bafeb 100644
--- a/pkgs/by-name/to/toybox/package.nix
+++ b/pkgs/by-name/to/toybox/package.nix
@@ -17,13 +17,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toybox";
-  version = "0.8.14";
+  version = "0.8.15";
 
   src = fetchFromGitHub {
     owner = "landley";
     repo = "toybox";
     tag = finalAttrs.version;
-    hash = "sha256-46iKwUSIQ4M9ZL86e4rY4hGcz8y06HZMC0mvNp3jR1s=";
+    hash = "sha256-eZz8s0+jUMGZ3QJ4vX3nXGl+JFJhqfvxDaNJQ8RTHLk=";
   };
 
   depsBuildBuild = optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
