From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kurve: 3.5.1 -> 3.6.1
Date: Thu, 10 Sep 2026 04:57:05 +0000
Message-ID: <561813.patch.d0ca661bcfc5@nixpkgs.nixlore.dev>
In-Reply-To: <561813@nixpkgs.nixlore.dev>
References: <561813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561813/commits/d0ca661bcfc5fa888d63d1fd07de9101cb007bfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kurve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kurve/package.nix b/pkgs/by-name/ku/kurve/package.nix
index 36af7658bd19..51f671b5d1a0 100644
--- a/pkgs/by-name/ku/kurve/package.nix
+++ b/pkgs/by-name/ku/kurve/package.nix
@@ -13,14 +13,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kurve";
-  version = "3.5.1";
+  version = "3.6.1";
   dontWrapQtApps = true;
 
   src = fetchFromGitHub {
     owner = "luisbocanegra";
     repo = "kurve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EEOKf/0Ti/PyhxUs4n56jRvDFBLVwsZx2icO5PzBIrQ=";
+    hash = "sha256-mrEcO7okpGzcKiZi0rz2Run8kBR9wx8yY5E9zROtNas=";
   };
 
   installPhase = ''
