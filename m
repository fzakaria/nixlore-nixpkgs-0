From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jadx: add Misaka13514 to maintainers
Date: Sat, 28 Feb 2026 20:36:55 +0000
Message-ID: <495299.patch.7c48fcfb5d33@nixpkgs.nixlore.dev>
In-Reply-To: <495299@nixpkgs.nixlore.dev>
References: <495299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495299/commits/7c48fcfb5d338c40d77f9290998530408742c2a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 106271ad0e2cb4fe76219ebe670de5fcfe0f2a03)
---
 pkgs/by-name/ja/jadx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jadx/package.nix b/pkgs/by-name/ja/jadx/package.nix
index 13d6f05ac71d..3928992ad3a9 100644
--- a/pkgs/by-name/ja/jadx/package.nix
+++ b/pkgs/by-name/ja/jadx/package.nix
@@ -106,6 +106,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     mainProgram = "jadx-gui";
-    maintainers = with lib.maintainers; [ emilytrau ];
+    maintainers = with lib.maintainers; [
+      emilytrau
+      Misaka13514
+    ];
   };
 })
