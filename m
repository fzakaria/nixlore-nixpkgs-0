From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openvino-genai: 2026.2.1.0 -> 2026.3.0.0
Date: Tue, 04 Aug 2026 16:17:47 +0000
Message-ID: <549199.patch.e83345430b36@nixpkgs.nixlore.dev>
In-Reply-To: <549199@nixpkgs.nixlore.dev>
References: <549199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549199/commits/e83345430b3639905398cf68f47c7670c26f7c76
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino.genai/releases/tag/2026.3.0.0
---
 pkgs/by-name/op/openvino-genai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index 0dff96c9a89f..e4f67033d8e9 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -54,7 +54,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-genai";
-  version = "2026.2.1.0";
+  version = "2026.3.0.0";
 
   __structuredAttrs = true;
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "openvinotoolkit";
       repo = "openvino.genai";
       tag = finalAttrs.version;
-      hash = "sha256-M8xxOsNvtIYIKvkrmOUnKv6gL/RAGuBfTBu3OPm3zRk=";
+      hash = "sha256-NlMXX+PpFE2pVHXxGKwJuN0W6BslIVrGijFV2m6GaYA=";
     };
 
   outputs = [
