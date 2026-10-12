From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ioctl-opt: fix license
Date: Mon, 12 Oct 2026 16:25:48 +0000
Message-ID: <573269.patch.1516611971ec@nixpkgs.nixlore.dev>
In-Reply-To: <573269@nixpkgs.nixlore.dev>
References: <573269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573269/commits/1516611971ececea06c55274a57a012b4d2fa616
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/ioctl-opt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ioctl-opt/default.nix b/pkgs/development/python-modules/ioctl-opt/default.nix
index 4ac0ecf0a8d4..c365b9f8e940 100644
--- a/pkgs/development/python-modules/ioctl-opt/default.nix
+++ b/pkgs/development/python-modules/ioctl-opt/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pythonified linux asm-generic/ioctl.h";
     homepage = "https://github.com/vpelletier/python-ioctl-opt";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ rnhmjoj ];
   };
 }
