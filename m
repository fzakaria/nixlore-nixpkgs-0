From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper-desktop: 2.8.0 -> 2.9.1
Date: Mon, 31 Aug 2026 05:44:49 +0000
Message-ID: <558248.patch.4e585d21f6f5@nixpkgs.nixlore.dev>
In-Reply-To: <558248@nixpkgs.nixlore.dev>
References: <558248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558248/commits/4e585d21f6f5066cfdc4120735fbdf40d44f15ec
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/Automattic/harper/releases/tag/v2.9.1

Assisted-by: tyce-darwin-maintainer-updates (GitHub Actions)
Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 pkgs/by-name/ha/harper-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index 367254108641..34441fe5f25e 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "harper-desktop";
-  version = "2.8.0";
+  version = "2.9.1";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/Automattic/harper/releases/download/v${finalAttrs.version}/Harper_${finalAttrs.version}_universal.dmg";
-    hash = "sha256-qF9FGsSGzf9lD1jXutFgKTGmgKdgSDXKraFKPA3tvJY=";
+    hash = "sha256-4A5QGuCEC7oBW9TkkbqKKoQ8MjbrlFWFCNxn1o2KFDs=";
   };
 
   sourceRoot = ".";
