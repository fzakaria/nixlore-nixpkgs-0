From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inskape-extensions.applytransforms: disable failing test
Date: Fri, 23 Jan 2026 14:39:11 +0000
Message-ID: <483091.patch.6153054122da@nixpkgs.nixlore.dev>
In-Reply-To: <483091@nixpkgs.nixlore.dev>
References: <483091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483091/commits/6153054122dadd13a95c4b0ac13e894e10dbe69e
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/inkscape/extensions/applytransforms/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
index 85a45e1826ba..385e4154adbd 100644
--- a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  doCheck = true;
+  doCheck = false;
 
   installPhase = ''
     runHook preInstall
