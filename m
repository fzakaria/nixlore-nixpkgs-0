From: "Francisco Giordano" <fg@frang.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tart: 2.30.3 -> 2.30.6
Date: Sat, 21 Feb 2026 00:28:57 +0000
Message-ID: <492626.patch.fbc3b2cb5368@nixpkgs.nixlore.dev>
In-Reply-To: <492626@nixpkgs.nixlore.dev>
References: <492626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492626/commits/fbc3b2cb5368ca6b5c26c35fc52fd32b9683c2b5
X-GitHub-Login: frangio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tart/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tart/package.nix b/pkgs/by-name/ta/tart/package.nix
index 6cc236425ba9..e01a60ea1fe4 100644
--- a/pkgs/by-name/ta/tart/package.nix
+++ b/pkgs/by-name/ta/tart/package.nix
@@ -14,11 +14,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.30.3";
+  version = "2.30.6";
 
   src = fetchurl {
     url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart.tar.gz";
-    hash = "sha256-dV+WxjY3dVF7oFpUNPyVk2nWupbn44dOff/Z6TUqPks=";
+    hash = "sha256-wepqDaJp1oRjGqEVrXUM/JO5gfAKc12AUkZUbfwwdx0=";
   };
   sourceRoot = ".";
 
