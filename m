From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: add flokli to maintainers
Date: Thu, 26 Nov 2026 03:57:11 +0000
Message-ID: <593427.patch.f9a7aeea25fc@nixpkgs.nixlore.dev>
In-Reply-To: <593427@nixpkgs.nixlore.dev>
References: <593427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593427/commits/f9a7aeea25fcfce564337cea9f57e90cb2064fc2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6cac6422b3eaac9ea78341d1ef34d6190d582ed9)
---
 pkgs/by-name/m1/m1n1/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index e136fc83e3a0..9aaed58968e6 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -149,7 +149,10 @@ stdenv.mkDerivation (finalAttrs: {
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
