From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.esptool: add maintainer tmarkus
Date: Wed, 01 Jul 2026 10:27:26 +0000
Message-ID: <537354.patch.ac2efd6046f9@nixpkgs.nixlore.dev>
In-Reply-To: <537354@nixpkgs.nixlore.dev>
References: <537354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537354/commits/ac2efd6046f9e4d0cc0a3ad0624ccf5428c572da
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esptool/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/esptool/default.nix b/pkgs/development/python-modules/esptool/default.nix
index b4a539d91535..054a21b4527b 100644
--- a/pkgs/development/python-modules/esptool/default.nix
+++ b/pkgs/development/python-modules/esptool/default.nix
@@ -142,6 +142,7 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       dotlambda
+      tmarkus
     ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "esptool";
