From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xfce4-settings: 4.20.2 -> 4.20.3
Date: Tue, 30 Dec 2025 15:02:47 +0000
Message-ID: <475333.patch.536e05a3603d@nixpkgs.nixlore.dev>
In-Reply-To: <475333@nixpkgs.nixlore.dev>
References: <475333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475333/commits/536e05a3603da14bc347690bd89803e551980abd
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-settings/-/compare/xfce4-settings-4.20.2...xfce4-settings-4.20.3
---
 pkgs/by-name/xf/xfce4-settings/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-settings/package.nix b/pkgs/by-name/xf/xfce4-settings/package.nix
index dbc5078e6499..9694bf28f248 100644
--- a/pkgs/by-name/xf/xfce4-settings/package.nix
+++ b/pkgs/by-name/xf/xfce4-settings/package.nix
@@ -24,6 +24,7 @@
   # https://gitlab.xfce.org/xfce/xfce4-settings/-/issues/222
   withUpower ? false,
   wlr-protocols,
+  xapp,
   xfconf,
   xf86inputlibinput,
   colord,
@@ -33,14 +34,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-settings";
-  version = "4.20.2";
+  version = "4.20.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "xfce";
     repo = "xfce4-settings";
     tag = "xfce4-settings-${finalAttrs.version}";
-    hash = "sha256-hx1ilXPcwWWDwNR/k2b+9vR5aCv9UlPR0d42OE6JxEk=";
+    hash = "sha256-dQyALVooaie2vkETghddKM4HqAZQmx3E9UJ+ChKtydc=";
   };
 
   nativeBuildInputs = [
@@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfce4util
     libxklavier
     wlr-protocols
+    xapp # org.x.apps.portal
     xf86inputlibinput
     xfconf
   ]
