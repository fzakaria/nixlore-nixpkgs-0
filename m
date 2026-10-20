From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libxcb-image: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:12:06 +0000
Message-ID: <576346.patch.7e96187ee67f@nixpkgs.nixlore.dev>
In-Reply-To: <576346@nixpkgs.nixlore.dev>
References: <576346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576346/commits/7e96187ee67fdcf7e550661ffc717dd24ce6248b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcb-image/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcb-image/package.nix b/pkgs/by-name/li/libxcb-image/package.nix
index 537b45f2b155..cdadf9569cc2 100644
--- a/pkgs/by-name/li/libxcb-image/package.nix
+++ b/pkgs/by-name/li/libxcb-image/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "XCB port of Xlib's XImage and XShmImage functions.";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcb-image";
