From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cgit: switch from sha256 to hash
Date: Mon, 06 Apr 2026 17:29:28 +0000
Message-ID: <507324.patch.ead688b1cf23@nixpkgs.nixlore.dev>
In-Reply-To: <507324@nixpkgs.nixlore.dev>
References: <507324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507324/commits/ead688b1cf233925d9321b90874906ec412102a0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgit/package.nix b/pkgs/by-name/cg/cgit/package.nix
index 4ff7ca269e82..d3d03dbdd0ab 100644
--- a/pkgs/by-name/cg/cgit/package.nix
+++ b/pkgs/by-name/cg/cgit/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://git.zx2c4.com/cgit/snapshot/cgit-1.2.3.tar.xz";
-    sha256 = "193d990ym10qlslk0p8mjwp2j6rhqa7fq0y1iff65lvbyv914pss";
+    hash = "sha256-5G0VCIO2b2U/2Y6/ndSk7AEJTUzJK0xdmHaG1yuwjkw=";
   };
 
   # cgit is tightly coupled with git and needs a git source tree to build.
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   # bump (look for "GIT_VER" in the top-level Makefile).
   gitSrc = fetchurl {
     url = "mirror://kernel/software/scm/git/git-2.25.1.tar.xz";
-    sha256 = "09lzwa183nblr6l8ib35g2xrjf9wm9yhk3szfvyzkwivdv69c9r2";
+    hash = "sha256-IieWzG478vn9dl+PCX2qPDmZu3hlrIioyXTZgYLinyY=";
   };
 
   separateDebugInfo = true;
