From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-town: 24.1.1 -> 24.2.0
Date: Wed, 18 Nov 2026 17:44:21 +0000
Message-ID: <590010.patch.57e6b852894d@nixpkgs.nixlore.dev>
In-Reply-To: <590010@nixpkgs.nixlore.dev>
References: <590010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590010/commits/57e6b852894da27e6881e76d711c5b6b10576bcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-town/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-town/package.nix b/pkgs/by-name/gi/git-town/package.nix
index d61c17e5a11e..54d4585f76e0 100644
--- a/pkgs/by-name/gi/git-town/package.nix
+++ b/pkgs/by-name/gi/git-town/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-town";
-  version = "24.1.1";
+  version = "24.2.0";
 
   src = fetchFromGitHub {
     owner = "git-town";
     repo = "git-town";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iBqwCfXcKzkdybWc10zZXP5xuZyidOJoSTlocOIbHSY=";
+    hash = "sha256-tEFQZCvVREA2cGXLm7ctjJiqHECTcmOjgdLUuCSgQZY=";
   };
 
   vendorHash = null;
