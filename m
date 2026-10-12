From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpr: 1.14.2 -> 1.15.0
Date: Mon, 12 Oct 2026 17:06:23 +0000
Message-ID: <573277.patch.7d73499b8b47@nixpkgs.nixlore.dev>
In-Reply-To: <573277@nixpkgs.nixlore.dev>
References: <573277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573277/commits/7d73499b8b47faa7c803e1e93add77358de1b885
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcpr/package.nix b/pkgs/by-name/li/libcpr/package.nix
index 082c36caa981..a3386a929321 100644
--- a/pkgs/by-name/li/libcpr/package.nix
+++ b/pkgs/by-name/li/libcpr/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "1.14.2";
+  version = "1.15.0";
 in
 stdenv.mkDerivation {
   pname = "libcpr";
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     owner = "libcpr";
     repo = "cpr";
     rev = version;
-    hash = "sha256-fglJNQzf+5c5nJysxqTxE4EWSQO0GVauLV8yLypQMPs=";
+    hash = "sha256-IyAXO1wdSmVslBkee/IkKr4oP+x8dzpT8pHTn1JOLTY=";
   };
 
   nativeBuildInputs = [
