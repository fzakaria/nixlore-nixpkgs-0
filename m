From: "David Schneider" <101905225+purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sccmhunter: 1.1.10 -> 2.0.0
Date: Wed, 25 Feb 2026 18:47:51 +0000
Message-ID: <494116.patch.239b950d44ad@nixpkgs.nixlore.dev>
In-Reply-To: <494116@nixpkgs.nixlore.dev>
References: <494116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494116/commits/239b950d44ad67933f0e505066413c4e2cd8f6a6
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccmhunter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
index c0e68e1107b4..fca62c6e2832 100644
--- a/pkgs/by-name/sc/sccmhunter/package.nix
+++ b/pkgs/by-name/sc/sccmhunter/package.nix
@@ -7,14 +7,14 @@
 }:
 python312Packages.buildPythonApplication (finalAttrs: {
   pname = "sccmhunter";
-  version = "1.1.10";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "garrettfoster13";
     repo = "sccmhunter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-657xwD5Sk8vU3MSGj7Yuu/lh7SRS25VFk/igKhq1pks=";
+    hash = "sha256-aWZx5KfsuhyT08OmYFHKVO8Sr9g5WHXpKLpijo2TAPI=";
   };
 
   build-system = with python312Packages; [
