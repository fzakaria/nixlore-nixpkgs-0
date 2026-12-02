From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvisor: 20261116.0 -> 20261123.2
Date: Wed, 02 Dec 2026 07:11:56 +0000
Message-ID: <596457.patch.45e8b3acc58d@nixpkgs.nixlore.dev>
In-Reply-To: <596457@nixpkgs.nixlore.dev>
References: <596457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596457/commits/45e8b3acc58d737868684c9b5b97f39d52e6f094
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index a393729a829c..e33cc1e6c7a8 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule {
   pname = "gvisor";
-  version = "20261116.0";
+  version = "20261123.2";
 
   # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
@@ -21,8 +21,8 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "google";
     repo = "gvisor";
-    rev = "3eadbee7083407d44e0a12b94a9fdf4e59293f93";
-    hash = "sha256-Box8bmhxjiRCIWh5/OBCljNd0/j+nVU48D+kFQAn4VU=";
+    rev = "3d558fbd8ef2ebc0b21ba5ccc0b0996c585fd3ea";
+    hash = "sha256-A9HsCQngmfceYk65Psb73R2ohyfEtZzWLv8nEOyzAK8=";
   };
 
   # Replace the placeholder with the actual path to ldconfig
@@ -31,7 +31,7 @@ buildGoModule {
       --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
   '';
 
-  vendorHash = "sha256-TOKSscirbx+/17LYfDdNfoDS8E6aTLMbNAD0lMlqkn8=";
+  vendorHash = "sha256-LCmsOnwjDHoOdcT2aF6/EWdphVrVIRETUcK5z3IrtJM=";
 
   nativeBuildInputs = [ makeWrapper ];
 
