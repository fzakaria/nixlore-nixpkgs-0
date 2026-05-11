From: =?utf-8?q?Alberto_Merino_Risue=C3=B1o?= <Alberto.Merino@uclm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfabric: 2.5.0 -> 2.5.1
Date: Mon, 11 May 2026 19:03:40 +0000
Message-ID: <519114.patch.fd84cca63353@nixpkgs.nixlore.dev>
In-Reply-To: <519114@nixpkgs.nixlore.dev>
References: <519114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519114/commits/fd84cca63353f9fbbfb18e156f51d5f362c6c25e
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfabric/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfabric/package.nix b/pkgs/by-name/li/libfabric/package.nix
index 354455984786..2bd139469e2c 100644
--- a/pkgs/by-name/li/libfabric/package.nix
+++ b/pkgs/by-name/li/libfabric/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfabric";
-  version = "2.5.0";
+  version = "2.5.1";
 
   enableParallelBuilding = true;
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ofiwg";
     repo = "libfabric";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-VgVCsurXmeJdS6cUhSp6ILcL4b31FuycVB6lv7jf0JM=";
+    sha256 = "sha256-d8ZdHMo3ErwBtLtUiLetjR+wu6H9bj3jnGZDYX544Jc=";
   };
 
   outputs = [
