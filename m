From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.rtl8188eus-aircrack: add nix-julia to maintainers
Date: Thu, 05 Nov 2026 09:56:28 +0000
Message-ID: <583548.patch.6ece67258c5b@nixpkgs.nixlore.dev>
In-Reply-To: <583548@nixpkgs.nixlore.dev>
References: <583548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583548/commits/6ece67258c5b0622ba7d5776b92789206053536e
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
index 54e2efb0fbae..0337cfacb5b7 100644
--- a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
+++ b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation {
     description = "RealTek RTL8188eus WiFi driver with monitor mode & frame injection support";
     homepage = "https://github.com/gglluukk/rtl8188eus";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ moni ];
+    maintainers = with lib.maintainers; [
+      moni
+      nix-julia
+    ];
   };
 }
