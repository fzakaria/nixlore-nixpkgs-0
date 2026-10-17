From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: 14.7.1.2 -> 14.8.1
Date: Sat, 17 Oct 2026 21:31:34 +0000
Message-ID: <575406.patch.94ab92a523ce@nixpkgs.nixlore.dev>
In-Reply-To: <575406@nixpkgs.nixlore.dev>
References: <575406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575406/commits/94ab92a523ce5c6053250a89375f36c723c03ca5
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/so/sox_ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
index a94ec98e06c9..cf6874c22518 100644
--- a/pkgs/by-name/so/sox_ng/package.nix
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sox";
-  version = "14.7.1.2";
+  version = "14.8.1";
 
   src = fetchFromCodeberg {
     owner = "sox_ng";
     repo = "sox_ng";
     tag = "sox_ng-${finalAttrs.version}";
-    hash = "sha256-yIebX0a/fbpr/NMgiK+gjDPNValf3gITpxDSJAc6eAw=";
+    hash = "sha256-dCpYG9iUS374cedXk2dSO8N4qifLCXqlXfoiyJsxMIo=";
   };
 
   strictDeps = true;
