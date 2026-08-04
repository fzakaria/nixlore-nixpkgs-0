From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secp256k1: 0.7.1 -> 0.8.0
Date: Tue, 04 Aug 2026 03:03:11 +0000
Message-ID: <549011.patch.27855a127a93@nixpkgs.nixlore.dev>
In-Reply-To: <549011@nixpkgs.nixlore.dev>
References: <549011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549011/commits/27855a127a937164c9b4443280cd96e32587b095
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secp256k1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/secp256k1/package.nix b/pkgs/by-name/se/secp256k1/package.nix
index e13840d732b1..7f6b948c952a 100644
--- a/pkgs/by-name/se/secp256k1/package.nix
+++ b/pkgs/by-name/se/secp256k1/package.nix
@@ -8,13 +8,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "secp256k1";
 
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "bitcoin-core";
     repo = "secp256k1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DnBgetf+98n7B1JGtyTdxyc+yQ51A3+ueTIPPSWCm4E=";
+    hash = "sha256-748wsQsZpbZPVVNBhCQW7xbsR8XkRu2Ikx6s/Dl1elg=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
