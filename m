From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libxcb-render-util: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:12:07 +0000
Message-ID: <576346.patch.fe41e327402e@nixpkgs.nixlore.dev>
In-Reply-To: <576346@nixpkgs.nixlore.dev>
References: <576346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576346/commits/fe41e327402e3a8505fda824d6ab0d8fa2f86224
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcb-render-util/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcb-render-util/package.nix b/pkgs/by-name/li/libxcb-render-util/package.nix
index b294202e9c43..5061a659ea53 100644
--- a/pkgs/by-name/li/libxcb-render-util/package.nix
+++ b/pkgs/by-name/li/libxcb-render-util/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "XCB convenience functions for the Render extension";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcb-render-util";
