From: "svenpol08" <svenpol8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shadps4: 0.13.0 -> 0.15.0
Date: Sat, 18 Apr 2026 19:26:57 +0000
Message-ID: <511214.patch.47ab6981ecf7@nixpkgs.nixlore.dev>
In-Reply-To: <511214@nixpkgs.nixlore.dev>
References: <511214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511214/commits/47ab6981ecf717c973c6eea09bdbc47202f81442
X-GitHub-Login: svenpol08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 87b323bf5a9a..b7a248f85e4e 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -57,13 +57,13 @@
 # relies on std::sinf & co, which was broken in GCC until GCC 14: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=79700
 gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.13.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-zc3zhFTphty/vwioFEOfhgXttpD9MG2F7+YJYcW0H2w=";
+    hash = "sha256-ZYY8PlHEz6jj000Lrllqsk4Da6/CnNdSQHx1+89+yZM=";
     fetchSubmodules = true;
 
     leaveDotGit = true;
