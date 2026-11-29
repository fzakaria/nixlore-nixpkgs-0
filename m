From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: 2.7.0 -> 2.8.0
Date: Sun, 29 Nov 2026 15:42:42 +0000
Message-ID: <595089.patch.a97c9c5f2478@nixpkgs.nixlore.dev>
In-Reply-To: <595089@nixpkgs.nixlore.dev>
References: <595089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595089/commits/a97c9c5f24789deaf607837a38f7f50da88565f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 81eaefedde3ebb56d851ae3268e5e7656495a150)
---
 pkgs/by-name/fc/fceux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 260afefbe16f..0ff4bc27e06f 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -31,13 +31,13 @@ assert lib.elem ___qtVersion [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "TASEmulators";
     repo = "fceux";
-    rev = "fceux-${finalAttrs.version}";
-    hash = "sha256-DZYSBLATbJSKIx3ZqR7K7H/zfVqrJLn/vFSN0Y64/xg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7zjxuR26QZKWQBuya1eglTw/e9WBsNiveGRPh0ogmes=";
   };
 
   nativeBuildInputs = [
