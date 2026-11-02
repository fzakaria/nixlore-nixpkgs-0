From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddd: add maintainer evanwporter
Date: Mon, 02 Nov 2026 02:12:33 +0000
Message-ID: <582049.patch.46b19591f214@nixpkgs.nixlore.dev>
In-Reply-To: <582049@nixpkgs.nixlore.dev>
References: <582049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582049/commits/46b19591f2141d93a4f3b4908e5230549d364d33
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddd/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddd/package.nix b/pkgs/by-name/dd/ddd/package.nix
index dfd3d43f53aa..3bfae78f63a8 100644
--- a/pkgs/by-name/dd/ddd/package.nix
+++ b/pkgs/by-name/dd/ddd/package.nix
@@ -68,7 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/ddd";
     license = lib.licenses.gpl3Only;
     mainProgram = "ddd";
-    maintainers = with lib.maintainers; [ emilytrau ];
+    maintainers = with lib.maintainers; [
+      emilytrau
+      evanwporter
+    ];
     platforms = lib.platforms.unix;
   };
 })
