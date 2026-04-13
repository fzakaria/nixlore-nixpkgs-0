From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinyproxy: 1.11.2 -> 1.11.3
Date: Mon, 13 Apr 2026 10:29:12 +0000
Message-ID: <509511.patch.a71c54dc3547@nixpkgs.nixlore.dev>
In-Reply-To: <509511@nixpkgs.nixlore.dev>
References: <509511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509511/commits/a71c54dc3547cbdac3b78caf17860de65946d4c8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tinyproxy/tinyproxy/compare/1.11.2...1.11.3
---
 pkgs/by-name/ti/tinyproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinyproxy/package.nix b/pkgs/by-name/ti/tinyproxy/package.nix
index 2875acff42cc..9ab1e4826f0c 100644
--- a/pkgs/by-name/ti/tinyproxy/package.nix
+++ b/pkgs/by-name/ti/tinyproxy/package.nix
@@ -10,10 +10,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyproxy";
-  version = "1.11.2";
+  version = "1.11.3";
 
   src = fetchFromGitHub {
-    hash = "sha256-bpr/O723FmW2gb+85aJrwW5/U7R2HwbePTx15i3rpsE=";
+    hash = "sha256-In/ZG50i2jKl0x7yfSs3KHlBdm8NdXtspMJPiv4BW6g=";
     rev = finalAttrs.version;
     repo = "tinyproxy";
     owner = "tinyproxy";
