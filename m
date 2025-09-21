From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] kryoflux: 3.5.0r2 -> 3.5.0r4
Date: Sun, 21 Sep 2025 09:36:45 +0000
Message-ID: <444918.patch.69fb5ce3bc7f@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918/commits/69fb5ce3bc7f317d84aab09225ac66c47dcd4568
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kryoflux/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kr/kryoflux/package.nix b/pkgs/by-name/kr/kryoflux/package.nix
index 95f5ec9d5049..ca59971b308c 100644
--- a/pkgs/by-name/kr/kryoflux/package.nix
+++ b/pkgs/by-name/kr/kryoflux/package.nix
@@ -5,22 +5,20 @@
   fetchurl,
   makeWrapper,
   jre,
-  fmt_9,
   libusb1,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kryoflux";
   version = "3.50";
   src = fetchurl {
-    url = "https://www.kryoflux.com/download/kryoflux_${finalAttrs.version}_linux_r2.tar.gz";
-    hash = "sha256-qGFXu0FkmCB7cffOqNiOluDUww19MA/UuEVElgmSd3o=";
+    url = "https://www.kryoflux.com/download/kryoflux_${finalAttrs.version}_linux_r4.tar.gz";
+    hash = "sha256-8gPK980viDrWc3nY7YatVaGPqPcmvUP9b284sq6Ko6k=";
   };
   nativeBuildInputs = [
     makeWrapper
     autoPatchelfHook
   ];
   buildInputs = [
-    fmt_9
     libusb1
   ];
   dontBuild = true;
