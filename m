From: "dmayle" <douglas@mayle.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: 1.75 -> 1.75
Date: Sat, 19 Jul 2025 14:15:03 +0000
Message-ID: <426673.patch.3a9c4b9f327b@nixpkgs.nixlore.dev>
In-Reply-To: <426673@nixpkgs.nixlore.dev>
References: <426673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426673/commits/3a9c4b9f327ba2d9edb931545717ecb1fb30819f
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #409684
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
