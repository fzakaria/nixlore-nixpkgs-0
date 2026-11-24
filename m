From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] linuxPackages.hailo8: add aaravrav as maintainer
Date: Tue, 24 Nov 2026 17:33:51 +0000
Message-ID: <592652.patch.c5260eca71c8@nixpkgs.nixlore.dev>
In-Reply-To: <592652@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652/commits/c5260eca71c835fdac6ca727e1c28e5ab46d2b8f
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hailo8/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/hailo8/default.nix b/pkgs/os-specific/linux/hailo8/default.nix
index 2e36b1ea4682..dca83647e857 100644
--- a/pkgs/os-specific/linux/hailo8/default.nix
+++ b/pkgs/os-specific/linux/hailo8/default.nix
@@ -53,7 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Hailo 8 PCIe driver";
     homepage = "https://github.com/hailo-ai/hailort-drivers";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ hexa ];
+    maintainers = with lib.maintainers; [
+      hexa
+      aaravrav
+    ];
     platforms = lib.platforms.linux;
   };
 })
