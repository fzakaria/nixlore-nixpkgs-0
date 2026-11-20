From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libxdamage: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:06:09 +0000
Message-ID: <590940.patch.35a0306a275c@nixpkgs.nixlore.dev>
In-Reply-To: <590940@nixpkgs.nixlore.dev>
References: <590940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590940/commits/35a0306a275c1b2f0a6374b19fadd058b592387b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxdamage/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxdamage/package.nix b/pkgs/by-name/li/libxdamage/package.nix
index 5f1ef0f064cb..12164eb30283 100644
--- a/pkgs/by-name/li/libxdamage/package.nix
+++ b/pkgs/by-name/li/libxdamage/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X Damage Extension library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxdamage";
