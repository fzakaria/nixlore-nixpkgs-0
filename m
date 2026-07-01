From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geogram: 1.9.9 -> 1.10.1
Date: Wed, 01 Jul 2026 11:16:29 +0000
Message-ID: <537374.patch.0fdce976607d@nixpkgs.nixlore.dev>
In-Reply-To: <537374@nixpkgs.nixlore.dev>
References: <537374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537374/commits/0fdce976607dcfbce2fb5002e36c98038f94426c
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geogram/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geogram/package.nix b/pkgs/by-name/ge/geogram/package.nix
index 4f61552ea6cb..709458685834 100644
--- a/pkgs/by-name/ge/geogram/package.nix
+++ b/pkgs/by-name/ge/geogram/package.nix
@@ -9,16 +9,17 @@
   stb,
   libmeshb,
   rply,
+  onetbb,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "geogram";
-  version = "1.9.9";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "BrunoLevy";
     repo = "geogram";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wAq6j/HUOv6In49lJVRZ2iS6ugbtYOxHN3PwTE1HZks=";
+    hash = "sha256-1NkoI5V1w18jd22ElrE/Yon08F2wPvGNCC3XqxSOX54=";
     fetchSubmodules = true;
   };
 
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     stb
     libmeshb
     rply
+    onetbb
   ];
 
   patches = [
