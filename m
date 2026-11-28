From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libjodycode: 4.2 -> 4.3.1
Date: Sat, 28 Nov 2026 00:17:05 +0000
Message-ID: <594401.patch.a6f6f3a76a02@nixpkgs.nixlore.dev>
In-Reply-To: <594401@nixpkgs.nixlore.dev>
References: <594401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594401/commits/a6f6f3a76a02db3cdfa3eac48c36292302559057
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/jbruchon/libjodycode/releases/tag/v4.3
https://codeberg.org/jbruchon/libjodycode/releases/tag/v4.3.1
---
 pkgs/by-name/li/libjodycode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libjodycode/package.nix b/pkgs/by-name/li/libjodycode/package.nix
index 1800a4612b14..6fee019bcc30 100644
--- a/pkgs/by-name/li/libjodycode/package.nix
+++ b/pkgs/by-name/li/libjodycode/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjodycode";
-  version = "4.2";
+  version = "4.3.1";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jbruchon";
     repo = "libjodycode";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OLvxHNJvCutw83CwkEQi7V2AimJ9odqw3Sfa52CL7i8=";
+    hash = "sha256-zlqRQFAcFRXYo3r3rHZK0BYrTLTKdvMt/RIPAYOym0g=";
   };
 
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
