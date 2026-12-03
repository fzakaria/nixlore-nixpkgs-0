From: "Bohdan Tkachenko" <bohdan@tkachenko.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: add malix to maintainers
Date: Thu, 03 Dec 2026 01:58:19 +0000
Message-ID: <596884.patch.7ec7d243adb7@nixpkgs.nixlore.dev>
In-Reply-To: <596884@nixpkgs.nixlore.dev>
References: <596884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596884/commits/7ec7d243adb7c3c6e46c41490e68eac4b02c47a2
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-hub/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index 28ec686bebf7..e6dedaef20d4 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -196,6 +196,9 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = lib.attrNames sources;
     mainProgram = "antigravity";
-    maintainers = with lib.maintainers; [ BohdanTkachenko ];
+    maintainers = with lib.maintainers; [
+      BohdanTkachenko
+      malix
+    ];
   };
 })
