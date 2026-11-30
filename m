From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] iocaine: 3.5.1 -> 3.6.0
Date: Mon, 30 Nov 2026 10:49:22 +0000
Message-ID: <595508.patch.e2570b42c8b5@nixpkgs.nixlore.dev>
In-Reply-To: <595508@nixpkgs.nixlore.dev>
References: <595508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595508/commits/e2570b42c8b55e5fb8feb330f04b4c35c39affed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.madhouse-project.org/iocaine/iocaine/src/tag/iocaine-3.6.0/CHANGELOG.md
Diff: https://git.madhouse-project.org/iocaine/iocaine/compare/iocaine-3.5.1...iocaine-3.6.0
(cherry picked from commit 191d2c532e7434567a9b165a396763a77a652bf2)
---
 pkgs/by-name/io/iocaine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
index 05bb6ce7800a..b4c3b380ac2d 100644
--- a/pkgs/by-name/io/iocaine/package.nix
+++ b/pkgs/by-name/io/iocaine/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iocaine";
-  version = "3.5.1";
+  version = "3.6.0";
 
   src = fetchFromGitea {
     domain = "git.madhouse-project.org";
     owner = "iocaine";
     repo = "iocaine";
     tag = "iocaine-${finalAttrs.version}";
-    hash = "sha256-FkIgrptTiYZwHBa6blFeB4HrgTpMREbW004hKpcAKx0=";
+    hash = "sha256-3tjk6yKeWS2dP0mFkIL3NbxiNkiGMY41IQA+x0ZHxW4=";
   };
 
-  cargoHash = "sha256-GHveoZ19VaQie9D9i+yoKevB/cnxKd7GLnNOZcAqtJ0=";
+  cargoHash = "sha256-YGQ+y/LSkd2O5AodqWZeMiVLEz0ymDqTJOEyaLvgG+M=";
 
   __structuredAttrs = true;
 
