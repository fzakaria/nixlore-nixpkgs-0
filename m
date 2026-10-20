From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] font-util: enable structuredAttrs
Date: Tue, 20 Oct 2026 10:50:20 +0000
Message-ID: <576336.patch.ea3d5c435c56@nixpkgs.nixlore.dev>
In-Reply-To: <576336@nixpkgs.nixlore.dev>
References: <576336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576336/commits/ea3d5c435c56a4b61c1de4e25b196dab69308a1c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-util/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/font-util/package.nix b/pkgs/by-name/fo/font-util/package.nix
index 6e27bc59bb14..64db19e4ddbd 100644
--- a/pkgs/by-name/fo/font-util/package.nix
+++ b/pkgs/by-name/fo/font-util/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X.Org font package creation/installation utilities";
     homepage = "https://gitlab.freedesktop.org/xorg/font/util";
