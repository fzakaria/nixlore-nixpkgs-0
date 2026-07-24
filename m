From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-papu: 1.2.5 -> 1.2.7
Date: Fri, 24 Jul 2026 01:52:24 +0000
Message-ID: <545090.patch.abd183c6d7bb@nixpkgs.nixlore.dev>
In-Reply-To: <545090@nixpkgs.nixlore.dev>
References: <545090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545090/commits/abd183c6d7bbdf9f1b55070d78aa2dddbc2a4ec0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socalabs-papu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index 05d33d18198b..81a91b177029 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -31,13 +31,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "socalabs-papu";
-  version = "1.2.5";
+  version = "1.2.7";
 
   src = fetchFromGitHub {
     owner = "FigBug";
     repo = "PAPU";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gR04DnXMxGIjlUqxBaneljfzKyzTOrhxiW//rOAQhj8=";
+    hash = "sha256-oO8CseKiVwNo9DX0+YgVLJpKu51zaCmILd9gvu5W33c=";
     fetchSubmodules = true;
   };
 
