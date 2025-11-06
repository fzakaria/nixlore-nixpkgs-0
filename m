From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termsvg: update meta
Date: Thu, 06 Nov 2025 16:07:18 +0000
Message-ID: <459186.patch.02fa5ac8fee5@nixpkgs.nixlore.dev>
In-Reply-To: <459186@nixpkgs.nixlore.dev>
References: <459186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459186/commits/02fa5ac8fee5565ccc0950e42953d38b1069550b
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

capitalize user name in repo owner and meta.homepage
---
 pkgs/by-name/te/termsvg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/termsvg/package.nix b/pkgs/by-name/te/termsvg/package.nix
index 7a14d7112c58..be9e5a4ea63e 100644
--- a/pkgs/by-name/te/termsvg/package.nix
+++ b/pkgs/by-name/te/termsvg/package.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
   version = "0.10.0";
 
   src = fetchFromGitHub {
-    owner = "mrmarble";
+    owner = "MrMarble";
     repo = "termsvg";
     rev = "v${version}";
     hash = "sha256-tNvr8ptMortP7iI6GwT4AGbqTvNFposca8I2JribGnk=";
@@ -27,7 +27,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Record, share and export your terminal as a animated SVG image";
-    homepage = "https://github.com/mrmarble/termsvg";
+    homepage = "https://github.com/MrMarble/termsvg";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ pbsds ];
     mainProgram = "termsvg";
