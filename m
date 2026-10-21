From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxext: enable structuredAttrs
Date: Wed, 21 Oct 2026 21:51:29 +0000
Message-ID: <577042.patch.0a84ca355df6@nixpkgs.nixlore.dev>
In-Reply-To: <577042@nixpkgs.nixlore.dev>
References: <577042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577042/commits/0a84ca355df68e7393cf9f8562f8106a9363b2ba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxext/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxext/package.nix b/pkgs/by-name/li/libxext/package.nix
index 879d0c6233d9..5d9853247085 100644
--- a/pkgs/by-name/li/libxext/package.nix
+++ b/pkgs/by-name/li/libxext/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Xlib-based library for common extensions to the X11 protocol";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxext";
