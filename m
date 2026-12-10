From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] vimPlugins.url-open: 2.9.0 -> 2.11.0
Date: Thu, 10 Dec 2026 10:51:37 +0000
Message-ID: <600281.patch.d0033957e4fd@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/d0033957e4fd3cc384fb15d861c0cc68df46c480
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sontungexpt/url-open/releases/tag/v2.11.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ffdc8eca435d..49425c106e3a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -19108,12 +19108,12 @@ final: prev: {
 
   url-open = buildVimPlugin {
     pname = "url-open";
-    version = "2.9.0";
+    version = "2.11.0";
     src = fetchFromGitHub {
       owner = "sontungexpt";
       repo = "url-open";
-      tag = "v2.9.0";
-      hash = "sha256-wX0onelA7MRfLa4NpZTyaEJOnLs/gS9xZqbNLvrgdz8=";
+      tag = "v2.11.0";
+      hash = "sha256-Z9DLcg1uNiYe7xqbUOIB50Vp3DAoVm9mws9G4xFVnpc=";
     };
     meta.homepage = "https://github.com/sontungexpt/url-open/";
     meta.license = getLicenseFromSpdxId "MIT";
