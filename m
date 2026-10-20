From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libxcb-keysyms: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:12:10 +0000
Message-ID: <576346.patch.682569a03e4a@nixpkgs.nixlore.dev>
In-Reply-To: <576346@nixpkgs.nixlore.dev>
References: <576346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576346/commits/682569a03e4ab2e574d91aeb85b562c687d3b897
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcb-keysyms/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcb-keysyms/package.nix b/pkgs/by-name/li/libxcb-keysyms/package.nix
index 09015dbdfec7..e372db79c418 100644
--- a/pkgs/by-name/li/libxcb-keysyms/package.nix
+++ b/pkgs/by-name/li/libxcb-keysyms/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Standard X key constants and conversion to/from keycodes";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcb-keysyms";
