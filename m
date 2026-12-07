From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] vimPlugins.onedark-nvim: 1.0.3-unstable-2026-04-13 -> 1.2.3
Date: Mon, 07 Dec 2026 17:51:45 +0000
Message-ID: <598848.patch.54aaa51d7e18@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/54aaa51d7e180e2340bab123958751e1b668368e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/navarasu/onedark.nvim/releases/tag/v1.2.3
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b322e7911624..ea93614cf82c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14673,12 +14673,12 @@ final: prev: {
 
   onedark-nvim = buildVimPlugin {
     pname = "onedark.nvim";
-    version = "1.0.3-unstable-2026-04-13";
+    version = "1.2.3";
     src = fetchFromGitHub {
       owner = "navarasu";
       repo = "onedark.nvim";
-      rev = "df4792accde9db0043121f32628bcf8e645d9aea";
-      hash = "sha256-qOKXR/qfm3GsPSw0A5HOxvBaWJEUkelCcJJYHFFW8zc=";
+      tag = "v1.2.3";
+      hash = "sha256-9fdUxzthCuUwXO8qfKGazPvqgOyBeUUYZ0x8WkbE20A=";
     };
     meta.homepage = "https://github.com/navarasu/onedark.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
