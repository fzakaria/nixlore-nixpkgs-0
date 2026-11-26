From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: add flokli to maintainers
Date: Thu, 26 Nov 2026 03:57:20 +0000
Message-ID: <593428.patch.9775c367c93b@nixpkgs.nixlore.dev>
In-Reply-To: <593428@nixpkgs.nixlore.dev>
References: <593428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593428/commits/9775c367c93bd2de04f0a100c88665cb945ed0db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6cac6422b3eaac9ea78341d1ef34d6190d582ed9)
---
 pkgs/by-name/m1/m1n1/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index f0a1a8261734..0b40d2f06338 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -150,7 +150,10 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3
       asl20
     ];
-    maintainers = with lib.maintainers; [ sempiternal-aurora ];
+    maintainers = with lib.maintainers; [
+      flokli
+      sempiternal-aurora
+    ];
     platforms = [ "aarch64-linux" ];
   };
 })
