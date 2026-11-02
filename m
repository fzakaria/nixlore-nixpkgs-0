From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimalloc: 3.5.3 -> 3.6.1
Date: Mon, 02 Nov 2026 16:56:09 +0000
Message-ID: <582312.patch.c02c27cf21e6@nixpkgs.nixlore.dev>
In-Reply-To: <582312@nixpkgs.nixlore.dev>
References: <582312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582312/commits/c02c27cf21e61405cae8c1da083823a3e4b5f1f1
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/microsoft/mimalloc/releases/tag/v3.6.1

Assisted-by: Claude Code (claude-sonnet)
---
 pkgs/by-name/mi/mimalloc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index 0414492d9967..2487d1cc9d99 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mimalloc";
-  version = "3.5.3";
+  version = "3.6.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "mimalloc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GmLMWdUR2/VXJY7A8dZtwoV9FJIx0sxj8KWI4kG8IrU=";
+    hash = "sha256-9ojjdV48VSWQ6Wiycmr7Dw44cNAV5doie6oWlMe7i00=";
   };
 
   doCheck = !stdenv.hostPlatform.isStatic;
