From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorgproto: enable structuredAttrs
Date: Sun, 18 Oct 2026 16:55:20 +0000
Message-ID: <575663.patch.c6c8e45445ae@nixpkgs.nixlore.dev>
In-Reply-To: <575663@nixpkgs.nixlore.dev>
References: <575663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575663/commits/c6c8e45445aebab5585418251c9650ede9fbcb0e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorgproto/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xo/xorgproto/package.nix b/pkgs/by-name/xo/xorgproto/package.nix
index e36e92a8de03..eb1c2da89412 100644
--- a/pkgs/by-name/xo/xorgproto/package.nix
+++ b/pkgs/by-name/xo/xorgproto/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X Window System unified protocol definitions";
     homepage = "https://gitlab.freedesktop.org/xorg/proto/xorgproto";
