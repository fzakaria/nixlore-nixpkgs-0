From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxmu: enable structuredAttrs
Date: Thu, 26 Nov 2026 20:38:36 +0000
Message-ID: <593826.patch.ea4703ca381a@nixpkgs.nixlore.dev>
In-Reply-To: <593826@nixpkgs.nixlore.dev>
References: <593826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593826/commits/ea4703ca381a7959e1cd30900b074fe32d0e385a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxmu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxmu/package.nix b/pkgs/by-name/li/libxmu/package.nix
index ca531f255210..fff446e61538 100644
--- a/pkgs/by-name/li/libxmu/package.nix
+++ b/pkgs/by-name/li/libxmu/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X miscellaneous utility routines library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxmu";
