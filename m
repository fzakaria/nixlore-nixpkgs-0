From: "Douglas Mayle" <douglas@mayle.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whiserp-cpp: 1.75 -> 1.76 Fixes #409684
Date: Sat, 19 Jul 2025 22:03:20 +0000
Message-ID: <426773.patch.32ec35fbfa36@nixpkgs.nixlore.dev>
In-Reply-To: <426773@nixpkgs.nixlore.dev>
References: <426773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426773/commits/32ec35fbfa3613a38090b0514d10528f5377203d
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 55c0d357e5d8..7a1d5e5995a7 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -72,13 +72,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "whisper-cpp";
-  version = "1.7.5";
+  version = "1.7.6";
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "whisper.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tvCT0QRdmRGsjtQZcEZMgSe2/47tSkfdaPqS/2MuQTs=";
+    hash = "sha256-dppBhiCS4C3ELw/Ckx5W0KOMUvOHUiisdZvkS7gkxj4=";
   };
 
   # The upstream download script tries to download the models to the
