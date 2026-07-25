From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bomly: 0.18.0 -> 0.21.1
Date: Sat, 25 Jul 2026 21:40:29 +0000
Message-ID: <545769.patch.5488f6a6ddca@nixpkgs.nixlore.dev>
In-Reply-To: <545769@nixpkgs.nixlore.dev>
References: <545769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545769/commits/5488f6a6ddcaa8f1d19989d5fd23f8d095cb3a24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bomly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bomly/package.nix b/pkgs/by-name/bo/bomly/package.nix
index 02667684cf59..3bad55142b8c 100644
--- a/pkgs/by-name/bo/bomly/package.nix
+++ b/pkgs/by-name/bo/bomly/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "bomly";
-  version = "0.18.0";
+  version = "0.21.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "bomly-dev";
     repo = "bomly-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U7h9U4wiKohJQUauD8lmTScEWpT0kHZobJnJp8u0VbI=";
+    hash = "sha256-oatmSPREtAL8M7xWMkWkFMn49Ey/5GmJegLdQrRa3T4=";
   };
 
-  vendorHash = "sha256-rO1hymsyc6Ar7PtNLymP66tKK6X6mwVz4kQt4UzzwDI=";
+  vendorHash = "sha256-AFyF31OT3wsd4EM+NlWNTKyLnJXxr+UKtY+k6AL7SrA=";
 
   # .gitattributes excludes all testdata from the GitHub tarball
   postPatch = ''
