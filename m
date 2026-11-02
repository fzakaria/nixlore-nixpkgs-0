From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlights: 2026.18 -> 2026.21
Date: Mon, 02 Nov 2026 23:13:43 +0000
Message-ID: <582457.patch.b63007ab1f13@nixpkgs.nixlore.dev>
In-Reply-To: <582457@nixpkgs.nixlore.dev>
References: <582457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582457/commits/b63007ab1f1365ccc323e42402bbdcf85ffc1b3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlights/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlights/package.nix b/pkgs/by-name/xl/xlights/package.nix
index 467bc5bec645..ea7a083e2ac2 100644
--- a/pkgs/by-name/xl/xlights/package.nix
+++ b/pkgs/by-name/xl/xlights/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "xlights";
-  version = "2026.18";
+  version = "2026.21";
 
   src = fetchurl {
     url = "https://github.com/smeighan/xLights/releases/download/${finalAttrs.version}/xLights-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-Yq/7iLmpsDz1Fkl0rGm87+NcVZcZ0VezNk5NSlq0IUs=";
+    hash = "sha256-KNfmM2T60cD4LpAG/BZDnNdPp4aQ7skEBENgnfjxJc4=";
   };
 
   extraInstallCommands = ''
