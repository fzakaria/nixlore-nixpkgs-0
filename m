From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] lisette: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:29 +0000
Message-ID: <600188.patch.b87b8c9ae022@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/b87b8c9ae022ad1f646309994db03694e4b007ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b22ab4fdd1d437754efb04977b7804f685272c9)
---
 pkgs/by-name/li/lisette/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lisette/package.nix b/pkgs/by-name/li/lisette/package.nix
index dda588ad61d0..ee62d0805ddb 100644
--- a/pkgs/by-name/li/lisette/package.nix
+++ b/pkgs/by-name/li/lisette/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/ivov/lisette";
     changelog = "https://github.com/ivov/lisette/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "lis";
   };
 })
