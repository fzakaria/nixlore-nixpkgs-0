From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdnf: fix license
Date: Mon, 12 Oct 2026 15:18:43 +0000
Message-ID: <573246.patch.dba3f8d6e9d2@nixpkgs.nixlore.dev>
In-Reply-To: <573246@nixpkgs.nixlore.dev>
References: <573246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573246/commits/dba3f8d6e9d285a9eadac52bf36f394fb35ed8e1
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/li/libdnf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdnf/package.nix b/pkgs/by-name/li/libdnf/package.nix
index 042257fa5d6d..54fc507914dd 100644
--- a/pkgs/by-name/li/libdnf/package.nix
+++ b/pkgs/by-name/li/libdnf/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Package management library";
     homepage = "https://github.com/rpm-software-management/libdnf";
     changelog = "https://github.com/rpm-software-management/libdnf/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ katexochen ];
   };
