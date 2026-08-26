From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openvino-genai: 2026.3.0.0 -> 2026.3.1.0
Date: Wed, 26 Aug 2026 12:41:10 +0000
Message-ID: <556726.patch.6ef07bd365b0@nixpkgs.nixlore.dev>
In-Reply-To: <556726@nixpkgs.nixlore.dev>
References: <556726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556726/commits/6ef07bd365b0f4a9240cb162fb37691451a357c9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino.genai/releases/tag/2026.3.1.0
---
 pkgs/by-name/op/openvino-genai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index e4f67033d8e9..079cfbd7fcd7 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -54,7 +54,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-genai";
-  version = "2026.3.0.0";
+  version = "2026.3.1.0";
 
   __structuredAttrs = true;
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "openvinotoolkit";
       repo = "openvino.genai";
       tag = finalAttrs.version;
-      hash = "sha256-NlMXX+PpFE2pVHXxGKwJuN0W6BslIVrGijFV2m6GaYA=";
+      hash = "sha256-iZfsOyqtpPdJXhxxzA9m17y6+TViXCI1XK19BnDDdTY=";
     };
 
   outputs = [
