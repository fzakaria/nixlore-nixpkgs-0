From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/93] linuxPackages.hailo8: fix metadata
Date: Thu, 26 Nov 2026 10:36:41 +0000
Message-ID: <593545.patch.6891b57c2cbb@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/6891b57c2cbb6478584329870fa3b6059258962d
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hailo8/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hailo8/default.nix b/pkgs/os-specific/linux/hailo8/default.nix
index 1ee1dd9eff25..3272326e1ec7 100644
--- a/pkgs/os-specific/linux/hailo8/default.nix
+++ b/pkgs/os-specific/linux/hailo8/default.nix
@@ -45,11 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    description = "Hailo 10/15 PCIe driver";
+    description = "Hailo 8 PCIe driver";
     homepage = "https://github.com/hailo-ai/hailort-drivers";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ hexa ];
-    mainProgram = "hailort-drivers";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
