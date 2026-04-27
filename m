From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-do: 0.5.4 -> 0.6.0
Date: Mon, 27 Apr 2026 00:06:03 +0000
Message-ID: <513820.patch.4e98d4db866e@nixpkgs.nixlore.dev>
In-Reply-To: <513820@nixpkgs.nixlore.dev>
References: <513820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513820/commits/4e98d4db866eeb4fd7303dbbf78a280bf1f75009
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-do/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-do/package.nix b/pkgs/by-name/gh/gh-do/package.nix
index 2f873df9e472..2829afed57f1 100644
--- a/pkgs/by-name/gh/gh-do/package.nix
+++ b/pkgs/by-name/gh/gh-do/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gh-do";
-  version = "0.5.4";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "gh-do";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TzdaQ/E9D3gB1Q84SCRetLoA95c/BjJlgfZGbntjCVU=";
+    hash = "sha256-V88ijuj2s2vxqDFoQkL9CSllCIqUsYcSNBth3MQUhYw=";
   };
 
   vendorHash = "sha256-TPHDiMzJtXXRBFd8lacXeMC+AB1Gc1pMyJPJeVLCkKo=";
