From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] eclipse-mat: add dfjay as maintainer
Date: Sun, 02 Aug 2026 09:22:56 +0000
Message-ID: <548368.patch.6e4c87c5c120@nixpkgs.nixlore.dev>
In-Reply-To: <548368@nixpkgs.nixlore.dev>
References: <548368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548368/commits/6e4c87c5c1208275f1ce483ba3eb81c05fcc92fd
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 0358119b0c2a..ca009a3e19b5 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -160,7 +160,10 @@ stdenvNoCC.mkDerivation (
       ];
       license = lib.licenses.epl20;
       mainProgram = "eclipse-mat";
-      maintainers = [ lib.maintainers.ktor ];
+      maintainers = with lib.maintainers; [
+        ktor
+        dfjay
+      ];
       platforms = lib.attrNames sources;
     };
   }
