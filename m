From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libxinerama: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:06:11 +0000
Message-ID: <590940.patch.3c7cab3ee22c@nixpkgs.nixlore.dev>
In-Reply-To: <590940@nixpkgs.nixlore.dev>
References: <590940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590940/commits/3c7cab3ee22c0768d9bd6c3382058012783defc1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxinerama/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxinerama/package.nix b/pkgs/by-name/li/libxinerama/package.nix
index 5515e281cf7d..13e0f77a65f2 100644
--- a/pkgs/by-name/li/libxinerama/package.nix
+++ b/pkgs/by-name/li/libxinerama/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for Xinerama extension to X11 Protocol";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxinerama";
