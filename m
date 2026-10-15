From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdschema: 0.15.4 -> 0.15.5
Date: Thu, 15 Oct 2026 18:46:39 +0000
Message-ID: <574554.patch.a564cd576f02@nixpkgs.nixlore.dev>
In-Reply-To: <574554@nixpkgs.nixlore.dev>
References: <574554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574554/commits/a564cd576f0240bbaf51f649168a8242af02c99f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdschema/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdschema/package.nix b/pkgs/by-name/md/mdschema/package.nix
index a014aaa3698b..a5fd965b99f4 100644
--- a/pkgs/by-name/md/mdschema/package.nix
+++ b/pkgs/by-name/md/mdschema/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "mdschema";
-  version = "0.15.4";
+  version = "0.15.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jackchuka";
     repo = "mdschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zsSiK/6/2EzI/yPi0MacucM/cg3z+s+n14Fsv195yxw=";
+    hash = "sha256-C1kgwC8av0h9J6+NFDEZzGNc+llNIEwMtiolzSjPVcY=";
   };
 
-  vendorHash = "sha256-m2nwsdYab7w+aT7a4eXXKjnTRCaddm5z9aJRk2KTyN4=";
+  vendorHash = "sha256-4huAj+8K9KjaXe66py+Ebp5Jx/B78nbx5KaOa0a5gJI=";
 
   ldflags = [
     "-s"
