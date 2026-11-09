From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: 3.3.6 -> 3.3.11
Date: Mon, 09 Nov 2026 12:14:51 +0000
Message-ID: <585418.patch.9b19e69c95d7@nixpkgs.nixlore.dev>
In-Reply-To: <585418@nixpkgs.nixlore.dev>
References: <585418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585418/commits/9b19e69c95d76579dd5bc371452c790ad607018d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index 6440f6212888..5f4862cd841a 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reqable";
-  version = "3.3.6";
+  version = "3.3.11";
 
   src = fetchurl {
     url = "https://github.com/reqable/reqable-app/releases/download/${finalAttrs.version}/reqable-app-linux-x86_64.deb";
-    hash = "sha256-NAP1WYtZcvrt8bqKES9/gbyE7BiJ3cmTaSyiFpPiOro=";
+    hash = "sha256-+fpFTu9eZjjyCSFRKK3b6hxxHm5mOR5XZXMXCR1qW5s=";
   };
 
   nativeBuildInputs = [
