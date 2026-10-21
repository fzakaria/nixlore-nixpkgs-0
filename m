From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxfont_1: enable structuredAttrs
Date: Wed, 21 Oct 2026 22:34:50 +0000
Message-ID: <577076.patch.63b957071ec2@nixpkgs.nixlore.dev>
In-Reply-To: <577076@nixpkgs.nixlore.dev>
References: <577076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577076/commits/63b957071ec2be8d984f7ddd84c2d580517f2d1f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxfont_1/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxfont_1/package.nix b/pkgs/by-name/li/libxfont_1/package.nix
index 421f34dd9afe..d3978afcefc7 100644
--- a/pkgs/by-name/li/libxfont_1/package.nix
+++ b/pkgs/by-name/li/libxfont_1/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X font handling library for server & utilities";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxfont";
