From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxi: enable structuredAttrs
Date: Fri, 16 Oct 2026 23:13:04 +0000
Message-ID: <575027.patch.5b2601cc13dd@nixpkgs.nixlore.dev>
In-Reply-To: <575027@nixpkgs.nixlore.dev>
References: <575027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575027/commits/5b2601cc13dd3ea92e24f3d7946120968a956a01
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxi/package.nix b/pkgs/by-name/li/libxi/package.nix
index 0475ba395175..79b8cce71e31 100644
--- a/pkgs/by-name/li/libxi/package.nix
+++ b/pkgs/by-name/li/libxi/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "library for the X Input Extension";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxi";
