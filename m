From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] librepods: add Cameo007 as maintainer
Date: Thu, 18 Sep 2025 21:45:38 +0000
Message-ID: <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
In-Reply-To: <444137@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137/commits/5c4a0a541a060625ff74a6d877b8e5d1650969a1
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librepods/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
index 28f218994d7f..421b5b4abd80 100644
--- a/pkgs/by-name/li/librepods/package.nix
+++ b/pkgs/by-name/li/librepods/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "AirPods liberated from Apple's ecosystem";
     license = lib.licenses.gpl3;
     mainProgram = "librepods";
-    maintainers = [ lib.maintainers.thefossguy ];
+    maintainers = with lib.maintainers; [
+      thefossguy
+      Cameo007
+    ];
   };
 })
