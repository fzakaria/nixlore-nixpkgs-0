From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] vimPlugins.onedark-nvim: 1.2.3 -> 1.3.0
Date: Thu, 10 Dec 2026 10:51:35 +0000
Message-ID: <600281.patch.b6008fdca49e@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/b6008fdca49ee92862ce579e8176ca737b03d333
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/navarasu/onedark.nvim/releases/tag/v1.3.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index a2b8f3f9c323..e6dee9d58c5d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14673,12 +14673,12 @@ final: prev: {
 
   onedark-nvim = buildVimPlugin {
     pname = "onedark.nvim";
-    version = "1.2.3";
+    version = "1.3.0";
     src = fetchFromGitHub {
       owner = "navarasu";
       repo = "onedark.nvim";
-      tag = "v1.2.3";
-      hash = "sha256-9fdUxzthCuUwXO8qfKGazPvqgOyBeUUYZ0x8WkbE20A=";
+      tag = "v1.3.0";
+      hash = "sha256-ifhbh8n/dKfwdMNvc5prPDdLjJZadfp1BGLw1/YQgrc=";
     };
     meta.homepage = "https://github.com/navarasu/onedark.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
