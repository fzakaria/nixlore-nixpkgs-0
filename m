From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipeline: 4.1.1 -> 4.1.3
Date: Fri, 27 Nov 2026 13:42:29 +0000
Message-ID: <594102.patch.a080031489b6@nixpkgs.nixlore.dev>
In-Reply-To: <594102@nixpkgs.nixlore.dev>
References: <594102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594102/commits/a080031489b65dd095d00f76bb759049c2fea881
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipeline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index 9b783d9919ba..77a0cce350ef 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -32,18 +32,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pipeline";
-  version = "4.1.1";
+  version = "4.1.3";
 
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "pipeline";
     tag = finalAttrs.version;
-    hash = "sha256-92tU+0dGKeBB827Svn3YLVHg26A7aYv6xPHg0Uba+Sw=";
+    hash = "sha256-m9pzAsRhIhV2S7Jb2kNmkk3U1FPDYXAIAm1epmdEb/c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-4kfWN/s8lQ9x06V1URARHTyCOKK+LTpw87qSOvNWD7s=";
+    hash = "sha256-7L+iJQ0/JQqADCaGkJ048YT8ecUqi7kHoxHqJr5or4s=";
   };
 
   nativeBuildInputs = [
