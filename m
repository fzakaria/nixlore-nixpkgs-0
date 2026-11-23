From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] vimPlugins.carderne-pi-nvim: 0.2.6 -> 0.2.7
Date: Mon, 23 Nov 2026 10:46:25 +0000
Message-ID: <592074.patch.9b3b919c1d4e@nixpkgs.nixlore.dev>
In-Reply-To: <592074@nixpkgs.nixlore.dev>
References: <592074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592074/commits/9b3b919c1d4ebfc7d1f6dbbce120982c2d93709e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/carderne/pi-nvim/releases/tag/v0.2.7
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 45df6939eb67..f9efe6d2199a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2353,12 +2353,12 @@ final: prev: {
 
   carderne-pi-nvim = buildVimPlugin {
     pname = "carderne-pi-nvim";
-    version = "0.2.6";
+    version = "0.2.7";
     src = fetchFromGitHub {
       owner = "carderne";
       repo = "pi-nvim";
-      tag = "v0.2.6";
-      hash = "sha256-+aToqE10rq8mebxMfkf8r+aIrZpE/rdF4xdWol41lV0=";
+      tag = "v0.2.7";
+      hash = "sha256-AQo/g8ZgqDL17+XuNSO1JZpWzxmQMefqFs7sjfWJENo=";
     };
     meta.homepage = "https://github.com/carderne/pi-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
