From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxaw: enable structuredAttrs
Date: Thu, 26 Nov 2026 20:42:46 +0000
Message-ID: <593827.patch.e1f8509cd213@nixpkgs.nixlore.dev>
In-Reply-To: <593827@nixpkgs.nixlore.dev>
References: <593827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593827/commits/e1f8509cd213da3424a28533ec1b7047601f655c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxaw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxaw/package.nix b/pkgs/by-name/li/libxaw/package.nix
index 0f5bef3c01c6..43a23e32b9c2 100644
--- a/pkgs/by-name/li/libxaw/package.nix
+++ b/pkgs/by-name/li/libxaw/package.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X Athena Widget Set, based on the X Toolkit Intrinsics (Xt) Library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxaw";
