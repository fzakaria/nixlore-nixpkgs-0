From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] iocaine: add defelo as maintainer
Date: Mon, 30 Nov 2026 10:49:27 +0000
Message-ID: <595508.patch.d2f5bd7a5219@nixpkgs.nixlore.dev>
In-Reply-To: <595508@nixpkgs.nixlore.dev>
References: <595508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595508/commits/d2f5bd7a521986be5ca5d16e58d856bb86316be9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3cfa089bf5d4fac0dfba566dca5b014dc664f432)
---
 pkgs/by-name/io/iocaine/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
index b4c3b380ac2d..e8195cbcfbda 100644
--- a/pkgs/by-name/io/iocaine/package.nix
+++ b/pkgs/by-name/io/iocaine/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   rustPlatform,
 }:
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iocaine";
   version = "3.6.0";
@@ -42,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://iocaine.madhouse-project.org/";
     changelog = "https://git.madhouse-project.org/iocaine/iocaine/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
     platforms = lib.platforms.linux;
     mainProgram = "iocaine";
   };
