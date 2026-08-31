From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hash_extender: fix version, modernize
Date: Mon, 31 Aug 2026 21:05:35 +0000
Message-ID: <558547.patch.8def184688d6@nixpkgs.nixlore.dev>
In-Reply-To: <558547@nixpkgs.nixlore.dev>
References: <558547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558547/commits/8def184688d68da75e1134e63414bb3273eb7ab0
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hash_extender/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hash_extender/package.nix b/pkgs/by-name/ha/hash_extender/package.nix
index af192e02f956..c88185bcac1e 100644
--- a/pkgs/by-name/ha/hash_extender/package.nix
+++ b/pkgs/by-name/ha/hash_extender/package.nix
@@ -8,13 +8,16 @@
 
 stdenv.mkDerivation {
   pname = "hash_extender";
-  version = "unstable-2020-03-24";
+  version = "0-unstable-2020-03-24";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "iagox86";
     repo = "hash_extender";
     rev = "cb8aaee49f93e9c0d2f03eb3cafb429c9eed723d";
-    sha256 = "1fj118566hr1wv03az2w0iqknazsqqkak0mvlcvwpgr6midjqi9b";
+    hash = "sha256-K0UsW6wmv8s3o7uCqSbG+is7cQRcfDXA5iFDYwoKQbo=";
   };
 
   patches = [
