From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iocaine: 3.5.1 -> 3.6.0
Date: Sat, 28 Nov 2026 11:32:15 +0000
Message-ID: <594543.patch.98354a63174f@nixpkgs.nixlore.dev>
In-Reply-To: <594543@nixpkgs.nixlore.dev>
References: <594543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594543/commits/98354a63174fea67ce733f0c63ef6482e80e2e3f
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.madhouse-project.org/iocaine/iocaine/src/tag/iocaine-3.6.0/CHANGELOG.md
---
 pkgs/by-name/io/iocaine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
index 506a33ce60a8..31ed09c73489 100644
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
 
