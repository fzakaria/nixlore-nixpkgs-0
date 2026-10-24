From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpr: 1.15.0 -> 1.15.1
Date: Sat, 24 Oct 2026 09:04:21 +0000
Message-ID: <578219.patch.bcdc26f4e31f@nixpkgs.nixlore.dev>
In-Reply-To: <578219@nixpkgs.nixlore.dev>
References: <578219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578219/commits/bcdc26f4e31f45cc4d5ae96c7d5509e52b087990
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcpr/package.nix b/pkgs/by-name/li/libcpr/package.nix
index a3386a929321..c9a0cc3a1622 100644
--- a/pkgs/by-name/li/libcpr/package.nix
+++ b/pkgs/by-name/li/libcpr/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "1.15.0";
+  version = "1.15.1";
 in
 stdenv.mkDerivation {
   pname = "libcpr";
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     owner = "libcpr";
     repo = "cpr";
     rev = version;
-    hash = "sha256-IyAXO1wdSmVslBkee/IkKr4oP+x8dzpT8pHTn1JOLTY=";
+    hash = "sha256-f4Byq02cqxXiQ0M1/8nfJ0vr4l5rmbyqbdoR7f6stDM=";
   };
 
   nativeBuildInputs = [
