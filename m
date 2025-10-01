From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dq: 20250201 -> 20251001
Date: Wed, 01 Oct 2025 15:23:07 +0000
Message-ID: <447757.patch.2bf6e7a43ed2@nixpkgs.nixlore.dev>
In-Reply-To: <447757@nixpkgs.nixlore.dev>
References: <447757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447757/commits/2bf6e7a43ed2c0e2955a72eab8aaa043d5e07edb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dq/dq/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dq/dq/package.nix b/pkgs/by-name/dq/dq/package.nix
index 20f9673af874..f43d7b08e4e5 100644
--- a/pkgs/by-name/dq/dq/package.nix
+++ b/pkgs/by-name/dq/dq/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dq";
-  version = "20250201";
+  version = "20251001";
 
   src = fetchFromGitHub {
     owner = "janmojzis";
     repo = "dq";
     tag = finalAttrs.version;
-    hash = "sha256-SFX71SNLvBTxDC8xWOMAp2gYz+8K5fod2hSTzQAXpo8=";
+    hash = "sha256-+3NGtHx9DI7s3V8aIJkW25apYAoFuLuiQ4TGsr981c8=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -31,7 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Recursive DNS/DNSCurve server and comandline tool";
     homepage = "https://github.com/janmojzis/dq";
     changelog = "https://github.com/janmojzis/dq/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.cc0;
+    license = with lib.licenses; [
+      bsd0
+      cc0
+      mit
+      mit0
+    ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ sikmir ];
   };
