From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsv: remove perl deps
Date: Sat, 31 Jan 2026 02:57:08 +0000
Message-ID: <485539.patch.f6315dfcbc16@nixpkgs.nixlore.dev>
In-Reply-To: <485539@nixpkgs.nixlore.dev>
References: <485539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485539/commits/f6315dfcbc16e785f1419ff369b975954b18d0b3
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsv/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsv/package.nix b/pkgs/by-name/zs/zsv/package.nix
index d944db6054fb..3921685c2c76 100644
--- a/pkgs/by-name/zs/zsv/package.nix
+++ b/pkgs/by-name/zs/zsv/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  perl,
   jq,
 }:
 
@@ -17,8 +16,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6Gc9RDrQmayTnCoFHYN8B3gdqR3CPyyLWtO31WpnJ3o=";
   };
 
-  nativeBuildInputs = [ perl ];
-
   buildInputs = [ jq ];
 
   configureFlags = [
