From: "Philipp" <philipphickisch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: correct formatting of maintainers list in multiviewer-for-f1 package
Date: Sun, 08 Mar 2026 00:35:25 +0000
Message-ID: <497746.patch.a69131de0433@nixpkgs.nixlore.dev>
In-Reply-To: <497746@nixpkgs.nixlore.dev>
References: <497746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497746/commits/a69131de04332cb719f73a3f3088581730e4c2a1
X-GitHub-Login: philipp-tty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 27874dc676aa..b48764c75c0c 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -127,7 +127,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://multiviewer.app";
     downloadPage = "https://multiviewer.app/download";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ babeuh philipp-tty];
+    maintainers = with lib.maintainers; [
+      babeuh
+      philipp-tty
+    ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "multiviewer";
   };
