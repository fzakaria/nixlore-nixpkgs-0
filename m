From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] vimPlugins.ultisnips: 4.0 -> 5.0
Date: Mon, 07 Dec 2026 17:51:49 +0000
Message-ID: <598848.patch.9afaa4eb274f@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/9afaa4eb274f659f3a414460bbb6daf5fc2a7f84
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SirVer/ultisnips/releases/tag/5.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index becb0ea25d32..bb4dce469486 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -18968,12 +18968,12 @@ final: prev: {
 
   ultisnips = buildVimPlugin {
     pname = "ultisnips";
-    version = "4.0";
+    version = "5.0";
     src = fetchFromGitHub {
       owner = "SirVer";
       repo = "ultisnips";
-      tag = "4.0";
-      hash = "sha256-NeHaNtNU6/j9gufl/LKwIs7dvP0ld2SGxT2qPQYc7Cg=";
+      tag = "5.0";
+      hash = "sha256-9O88m6IgNlcl+8s99QuPlx1nt22dMxZMPJ6hk9cpTp4=";
     };
     meta.homepage = "https://github.com/SirVer/ultisnips/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
