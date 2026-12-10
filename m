From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] aws-c-sdkutils: 1.0.0 -> 1.0.1
Date: Thu, 10 Dec 2026 05:25:45 +0000
Message-ID: <600168.patch.cc01c945dc84@nixpkgs.nixlore.dev>
In-Reply-To: <600168@nixpkgs.nixlore.dev>
References: <600168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600168/commits/cc01c945dc84e59b460d999d1f6d57d558eb2c56
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210052545.Fc8ascKheIcNpOJAo8b_w4S_NlqW3Kqfv_1CkcaSwbs@z>

Diff: https://github.com/awslabs/aws-c-sdkutils/compare/v1.0.0...v1.0.1
---
 pkgs/by-name/aw/aws-c-sdkutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-sdkutils/package.nix b/pkgs/by-name/aw/aws-c-sdkutils/package.nix
index e6dcc833ea0b..6829a3e8ba9a 100644
--- a/pkgs/by-name/aw/aws-c-sdkutils/package.nix
+++ b/pkgs/by-name/aw/aws-c-sdkutils/package.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-sdkutils";
   # nixpkgs-update: no auto update
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-sdkutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SxEt4W5Bxdo+gJiP09FRKzGrqW/wO4NufRgBbWDph/g=";
+    hash = "sha256-OVKIDnnFxF1VBg7FajKsCZ1PwIMW/pP35K+VYNGTxXQ=";
   };
 
   nativeBuildInputs = [
