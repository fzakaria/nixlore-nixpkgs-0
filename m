From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux-qt6: 2.8.0 -> 2.8.1
Date: Fri, 11 Dec 2026 02:56:50 +0000
Message-ID: <600601.patch.999fc9dc2254@nixpkgs.nixlore.dev>
In-Reply-To: <600601@nixpkgs.nixlore.dev>
References: <600601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600601/commits/999fc9dc2254121f865aafe8d109014630d096a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fceux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 0ff4bc27e06f..f5167449c034 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -31,13 +31,13 @@ assert lib.elem ___qtVersion [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
-  version = "2.8.0";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "TASEmulators";
     repo = "fceux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7zjxuR26QZKWQBuya1eglTw/e9WBsNiveGRPh0ogmes=";
+    hash = "sha256-J2LZIOAcpPM1scgLU363jJrMggfigXepyCzYm8th34k=";
   };
 
   nativeBuildInputs = [
