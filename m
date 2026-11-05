From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] faugus-launcher: remove unused dbus-python
Date: Thu, 05 Nov 2026 00:35:47 +0000
Message-ID: <583394.patch.3358f8b2aa65@nixpkgs.nixlore.dev>
In-Reply-To: <583394@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394/commits/3358f8b2aa65adf796a0761940205bcba24c1b51
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 4c72094298fc..582cd000af22 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -55,7 +55,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]);
 
   dependencies = with python3Packages; [
-    dbus-python
     pefile
     pillow
     psutil
