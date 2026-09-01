From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sirit: 1.0.5 -> 1.0.7
Date: Tue, 01 Sep 2026 08:55:19 +0000
Message-ID: <558722.patch.f71c177e36c2@nixpkgs.nixlore.dev>
In-Reply-To: <558722@nixpkgs.nixlore.dev>
References: <558722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558722/commits/f71c177e36c2d61f5fa2c93244f6b68e824d54a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sirit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sirit/package.nix b/pkgs/by-name/si/sirit/package.nix
index 09558597a4e1..b4a664a420c6 100644
--- a/pkgs/by-name/si/sirit/package.nix
+++ b/pkgs/by-name/si/sirit/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sirit";
-  version = "1.0.5";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "eden-emulator";
     repo = "sirit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T4f1C33rh8KEXPyxPiIbdDUQLGT3ufTIt4XmgSsLRpA=";
+    hash = "sha256-CW7Wh02EVdnQcKSiBw2OAoba4XAfafBStuhMAkijKwM=";
   };
 
   nativeBuildInputs = [
