From: "pyuzerika" <pyuzerika@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navicat-premium: 17.3.7 -> 18.0.2
Date: Fri, 23 Oct 2026 09:02:47 +0000
Message-ID: <577723.patch.1ab7b53c563e@nixpkgs.nixlore.dev>
In-Reply-To: <577723@nixpkgs.nixlore.dev>
References: <577723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577723/commits/1ab7b53c563e678c0dd3f688718c6d9c6884c1b8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navicat-premium/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
index d68dcc807510..13f3ddaee638 100644
--- a/pkgs/by-name/na/navicat-premium/package.nix
+++ b/pkgs/by-name/na/navicat-premium/package.nix
@@ -28,19 +28,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "navicat-premium";
-  version = "17.3.7";
+  version = "18.0.2";
 
   src = appimageTools.extract {
     inherit (finalAttrs) pname version;
     src =
       {
         x86_64-linux = fetchurl {
-          url = "https://web.archive.org/web/20260203040321/https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage";
-          hash = "sha256-bIIqDwhajE7+S/Mx7lUn3FC1ZvRbk5mwxYwsmELBlRc=";
+          url = "https://web.archive.org/web/20261023084705/https://dn.navicat.com/download/navicat18-premium-en-x86_64.AppImage";
+          hash = "sha256-hPu4ZFphUEiSUW0Jd8Emka5+Nxw5V97Q8/q+dzXlHo8=";
         };
         aarch64-linux = fetchurl {
-          url = "https://web.archive.org/web/20260203040711/https://dn.navicat.com/download/navicat17-premium-en-aarch64.AppImage";
-          hash = "sha256-2WOSwezm/utHaKUktrsWAfoXzCVMz+lfa1wyx0NtXMs=";
+          url = "https://web.archive.org/web/20261023084726/https://dn.navicat.com/download/navicat18-premium-en-aarch64.AppImage";
+          hash = "sha256-2JzGfqMVhwU9B96yz/vzsdlqVy0/WLFD6rSR85iqAb8=";
         };
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
