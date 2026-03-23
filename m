From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5Packages.qtinstaller: move env variable into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:33:33 +0000
Message-ID: <502546.patch.f818a8693594@nixpkgs.nixlore.dev>
In-Reply-To: <502546@nixpkgs.nixlore.dev>
References: <502546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502546/commits/f818a8693594a0d1ac5fe4996c52cf1f2b2cecbf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtinstaller/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtinstaller/default.nix b/pkgs/development/libraries/qtinstaller/default.nix
index c551ff49889b..258a6b7d2229 100644
--- a/pkgs/development/libraries/qtinstaller/default.nix
+++ b/pkgs/development/libraries/qtinstaller/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   ];
 
   setOutputFlags = false;
-  NIX_QT_SUBMODULE = true;
+  env.NIX_QT_SUBMODULE = true;
   dontWrapQtApps = true;
 
   installPhase = ''
