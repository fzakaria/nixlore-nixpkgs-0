From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openvino-genai: 2026.4.0.0 -> 2026.4.1.0
Date: Tue, 17 Nov 2026 05:02:33 +0000
Message-ID: <589326.patch.e110b9000b8a@nixpkgs.nixlore.dev>
In-Reply-To: <589326@nixpkgs.nixlore.dev>
References: <589326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589326/commits/e110b9000b8acaaafd373a01feeee67bf52cb90a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvinotoolkit/openvino.genai/compare/2026.4.0.0...2026.4.1.0

Changelog: https://github.com/openvinotoolkit/openvino.genai/releases/tag/2026.4.1.0
---
 pkgs/by-name/op/openvino-genai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index 7669ef155580..8bb9a199809d 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -55,7 +55,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-genai";
-  version = "2026.4.0.0";
+  version = "2026.4.1.0";
 
   __structuredAttrs = true;
 
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "openvinotoolkit";
       repo = "openvino.genai";
       tag = finalAttrs.version;
-      hash = "sha256-sRJbnXF7/CaHx86+dbIDv9FC1GthMW58vstQ4elf16Q=";
+      hash = "sha256-NgfzcBl3DPja2Jcf+9VFGsTQG1pKrJsB1FlbGpjY/bc=";
     };
 
   outputs = [
