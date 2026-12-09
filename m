From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lk-jwt-service: add rntpts to maintainers
Date: Wed, 09 Dec 2026 16:36:37 +0000
Message-ID: <599913.patch.c4ecde3ccc28@nixpkgs.nixlore.dev>
In-Reply-To: <599913@nixpkgs.nixlore.dev>
References: <599913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599913/commits/c4ecde3ccc281e995d5b553bd07249053bf13435
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfaabd61283568061eece60d0d57714d80d3a6b5)
---
 pkgs/by-name/lk/lk-jwt-service/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
index eac485c0b248..dd955a575488 100644
--- a/pkgs/by-name/lk/lk-jwt-service/package.nix
+++ b/pkgs/by-name/lk/lk-jwt-service/package.nix
@@ -45,7 +45,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Minimal service to issue LiveKit JWTs for MatrixRTC";
     homepage = "https://github.com/element-hq/lk-jwt-service";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ kilimnik ];
+    maintainers = with lib.maintainers; [
+      kilimnik
+      rntpts
+    ];
     mainProgram = "lk-jwt-service";
   };
 })
