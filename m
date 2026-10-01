From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper-desktop: 2.11.0 -> 2.12.0
Date: Thu, 01 Oct 2026 22:49:33 +0000
Message-ID: <569216.patch.77add76ce3c5@nixpkgs.nixlore.dev>
In-Reply-To: <569216@nixpkgs.nixlore.dev>
References: <569216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569216/commits/77add76ce3c5ad91a869eb3ea8e1d03400b1d46b
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Automattic/harper/releases/tag/v2.12.0
---
 pkgs/by-name/ha/harper-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index a8531bc7f3a0..97d1eb0a1d14 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "harper-desktop";
-  version = "2.11.0";
+  version = "2.12.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/Automattic/harper/releases/download/v${finalAttrs.version}/Harper_${finalAttrs.version}_universal.dmg";
-    hash = "sha256-eNrAsEW98pCMx+UoHQA+InSKp/b54FVE0KXf8VHNfok=";
+    hash = "sha256-HISXkEAS/QvVI2kZuKfasyFmu/jJ4n/nMKYw4iPRKCc=";
   };
 
   sourceRoot = ".";
