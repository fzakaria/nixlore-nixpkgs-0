From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] vimPlugins.carderne-pi-nvim: 0.2.7 -> 0.2.8
Date: Mon, 07 Dec 2026 17:51:36 +0000
Message-ID: <598848.patch.8d5c6e51502f@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/8d5c6e51502f4e38e163e1446519fb29cf87881e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/carderne/pi-nvim/releases/tag/v0.2.8
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 1d87631bec78..0a4beca66e5e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2353,12 +2353,12 @@ final: prev: {
 
   carderne-pi-nvim = buildVimPlugin {
     pname = "carderne-pi-nvim";
-    version = "0.2.7";
+    version = "0.2.8";
     src = fetchFromGitHub {
       owner = "carderne";
       repo = "pi-nvim";
-      tag = "v0.2.7";
-      hash = "sha256-AQo/g8ZgqDL17+XuNSO1JZpWzxmQMefqFs7sjfWJENo=";
+      tag = "v0.2.8";
+      hash = "sha256-jHo35cMmzHhmpg4+3Iazm2ViHwaf+qI4M6ly6iRZOUs=";
     };
     meta.homepage = "https://github.com/carderne/pi-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
