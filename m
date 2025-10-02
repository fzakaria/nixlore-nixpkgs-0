From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typescript: remove kachick from maintainers
Date: Thu, 02 Oct 2025 11:57:04 +0000
Message-ID: <447976.patch.c2cf235b185b@nixpkgs.nixlore.dev>
In-Reply-To: <447976@nixpkgs.nixlore.dev>
References: <447976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447976/commits/c2cf235b185b46f1fa9f9137e89099c95de5a75c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The need for specific workarounds is gone since the previous commit.
Therefore, I no longer need to remain as a package maintainer.
---
 pkgs/by-name/ty/typescript/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
index b4c2d3277164..792bad6e71f7 100644
--- a/pkgs/by-name/ty/typescript/package.nix
+++ b/pkgs/by-name/ty/typescript/package.nix
@@ -43,9 +43,7 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://www.typescriptlang.org/";
     changelog = "https://github.com/microsoft/TypeScript/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      kachick
-    ];
+    maintainers = [ ];
     mainProgram = "tsc";
   };
 })
