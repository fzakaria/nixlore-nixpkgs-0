From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] faugus-launcher: add `keenanweaver` to maintainers
Date: Thu, 05 Nov 2026 00:35:48 +0000
Message-ID: <583394.patch.d27a2af1c91c@nixpkgs.nixlore.dev>
In-Reply-To: <583394@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394/commits/d27a2af1c91ca9e280f09729f1daab705de1e7e7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 582cd000af22..a85e683af14d 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -114,7 +114,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/Faugus/faugus-launcher";
     changelog = "https://github.com/Faugus/faugus-launcher/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ RoGreat ];
+    maintainers = with lib.maintainers; [
+      RoGreat
+      keenanweaver
+    ];
     mainProgram = "faugus-launcher";
     platforms = lib.platforms.linux;
   };
