From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secp256k1: 0.6.0 -> 0.7.1
Date: Tue, 22 Jul 2025 04:27:38 +0000
Message-ID: <427320.patch.37e767f683ab@nixpkgs.nixlore.dev>
In-Reply-To: <427320@nixpkgs.nixlore.dev>
References: <427320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427320/commits/37e767f683ab31908ee62555d205ba0c41c541f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secp256k1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/secp256k1/package.nix b/pkgs/by-name/se/secp256k1/package.nix
index 657882187b53..0ac343bd4bf9 100644
--- a/pkgs/by-name/se/secp256k1/package.nix
+++ b/pkgs/by-name/se/secp256k1/package.nix
@@ -8,13 +8,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "secp256k1";
 
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "bitcoin-core";
     repo = "secp256k1";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-pCSNUSrPyN/lLYZm7zK/b9LICkThXOr6JAyFvHZSPW0=";
+    hash = "sha256-DnBgetf+98n7B1JGtyTdxyc+yQ51A3+ueTIPPSWCm4E=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
