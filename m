From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] libxrandr: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:06:12 +0000
Message-ID: <590940.patch.4622de940478@nixpkgs.nixlore.dev>
In-Reply-To: <590940@nixpkgs.nixlore.dev>
References: <590940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590940/commits/4622de940478bb7222f2c6b1910e9cbae7567c6a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxrandr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxrandr/package.nix b/pkgs/by-name/li/libxrandr/package.nix
index c4d67efbcf8e..fa60e25ab00b 100644
--- a/pkgs/by-name/li/libxrandr/package.nix
+++ b/pkgs/by-name/li/libxrandr/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Xlib Resize, Rotate and Reflection (RandR) extension library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxrandr";
