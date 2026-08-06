From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.7.2 -> 0.7.4
Date: Thu, 06 Aug 2026 18:22:18 +0000
Message-ID: <549951.patch.50f5f67c61da@nixpkgs.nixlore.dev>
In-Reply-To: <549951@nixpkgs.nixlore.dev>
References: <549951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549951/commits/50f5f67c61da4bd919ecdf61458cb4c69e09499b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufae/parla/compare/0.7.2...0.7.4

Changelog: https://github.com/trufae/parla/releases/tag/0.7.4
---
 pkgs/by-name/pa/parla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index f4de28f46808..a8825e2a6fd0 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.7.2";
+  version = "0.7.4";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-XXkNvcqdf7OPb86RYI6cd4RL0hNcFUhf1q8hf+qls/8=";
+    hash = "sha256-dR1iSEqia2ziey3MfPmzI5y/Q4QJk3KvBEvPN3mZjfw=";
   };
 
   nativeBuildInputs = [
