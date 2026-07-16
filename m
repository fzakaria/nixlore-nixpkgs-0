From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanarenshu: 0.1.1 -> 0.1.4
Date: Thu, 16 Jul 2026 19:34:26 +0000
Message-ID: <542685.patch.a468bacd7dec@nixpkgs.nixlore.dev>
In-Reply-To: <542685@nixpkgs.nixlore.dev>
References: <542685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542685/commits/a468bacd7deccf0f8c5435221e6d5fccfb278aee
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nuixyz/kanarenshu/compare/v0.1.1...v0.1.4

Changelog: https://github.com/nuixyz/kanarenshu/releases/tag/v0.1.4
---
 pkgs/by-name/ka/kanarenshu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kanarenshu/package.nix b/pkgs/by-name/ka/kanarenshu/package.nix
index 27b39c78ed7c..e8e848d5f344 100644
--- a/pkgs/by-name/ka/kanarenshu/package.nix
+++ b/pkgs/by-name/ka/kanarenshu/package.nix
@@ -7,14 +7,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "kanarenshu";
-  version = "0.1.1";
+  version = "0.1.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nuixyz";
     repo = "kanarenshu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ea3wDS5AsXXFvhff3RoYj1HTcVrUq3Cd4Vjz80R2seI=";
+    hash = "sha256-ROpZXGvleciJf+B3KVSIcsSES9+mtdLhcPFtGBpEmqY=";
   };
 
   vendorHash = "sha256-ES9+l6aDY8Y38yi4ufw2bpBPCW58L2oSlfXzh1TWGRE=";
