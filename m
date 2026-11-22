From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvisor: 20260406.0 -> 20261116.0
Date: Sun, 22 Nov 2026 04:52:24 +0000
Message-ID: <591592.patch.559d8898c3c7@nixpkgs.nixlore.dev>
In-Reply-To: <591592@nixpkgs.nixlore.dev>
References: <591592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591592/commits/559d8898c3c755b13da58160959f250bd8c63bf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 2adac49144c2..a393729a829c 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule {
   pname = "gvisor";
-  version = "20260406.0";
+  version = "20261116.0";
 
   # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
@@ -21,8 +21,8 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "google";
     repo = "gvisor";
-    rev = "db8d2c9abca39156c61ee2769d52b8a11accbe16";
-    hash = "sha256-T0ilLqZTX2KNZdR7wuMnYimnL+G5Tbkd77IULCZE764=";
+    rev = "3eadbee7083407d44e0a12b94a9fdf4e59293f93";
+    hash = "sha256-Box8bmhxjiRCIWh5/OBCljNd0/j+nVU48D+kFQAn4VU=";
   };
 
   # Replace the placeholder with the actual path to ldconfig
@@ -31,7 +31,7 @@ buildGoModule {
       --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
   '';
 
-  vendorHash = "sha256-RfumZ2XJ+68Y4oB27KpjAYhdFVmCnIUEYXBF7Yy/0IQ=";
+  vendorHash = "sha256-TOKSscirbx+/17LYfDdNfoDS8E6aTLMbNAD0lMlqkn8=";
 
   nativeBuildInputs = [ makeWrapper ];
 
