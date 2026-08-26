From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openvino: 2026.3.0 -> 2026.3.1
Date: Wed, 26 Aug 2026 12:41:08 +0000
Message-ID: <556726.patch.228c14dc6ce9@nixpkgs.nixlore.dev>
In-Reply-To: <556726@nixpkgs.nixlore.dev>
References: <556726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556726/commits/228c14dc6ce9d3ef0ad1adbdbb78c0b15572358a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino/releases/tag/2026.3.1
---
 pkgs/by-name/op/openvino/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 19f24e4f8f21..8946009c1340 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -55,14 +55,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino";
-  version = "2026.3.0";
+  version = "2026.3.1";
 
   src = fetchFromGitHub {
     owner = "openvinotoolkit";
     repo = "openvino";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-iZ2Z3yWJxzDqffdq8/grpbk3qXmSy/6i8ptMGBGBA0c=";
+    hash = "sha256-8oFTHNsxVfgssSFFKO61WoLNnonAcRoNJo8DW2Ec6s0=";
   };
 
   outputs = [
