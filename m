From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdschema: 0.15.3 -> 0.15.4
Date: Thu, 24 Sep 2026 07:21:20 +0000
Message-ID: <566408.patch.4dbbbeca062e@nixpkgs.nixlore.dev>
In-Reply-To: <566408@nixpkgs.nixlore.dev>
References: <566408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566408/commits/4dbbbeca062e26f49fd724429b725fec90a1d022
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdschema/package.nix b/pkgs/by-name/md/mdschema/package.nix
index 3ffc15991f4d..a014aaa3698b 100644
--- a/pkgs/by-name/md/mdschema/package.nix
+++ b/pkgs/by-name/md/mdschema/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "mdschema";
-  version = "0.15.3";
+  version = "0.15.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jackchuka";
     repo = "mdschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XI7KsxfPgVKSYjUOoVXLU6SIhYMVjlJyq05FgrLPL0k=";
+    hash = "sha256-zsSiK/6/2EzI/yPi0MacucM/cg3z+s+n14Fsv195yxw=";
   };
 
   vendorHash = "sha256-m2nwsdYab7w+aT7a4eXXKjnTRCaddm5z9aJRk2KTyN4=";
