From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] curl-impersonate: 1.4.2 -> 1.4.3
Date: Sat, 28 Feb 2026 18:59:31 +0000
Message-ID: <495277.patch.b2a8fa618b3c@nixpkgs.nixlore.dev>
In-Reply-To: <495277@nixpkgs.nixlore.dev>
References: <495277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495277/commits/b2a8fa618b3c0563faf538b3de956e8ad6b85095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a89202870ac2b2885ebe8649bd949be999f1ebff)
---
 pkgs/by-name/cu/curl-impersonate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index ee93a60d52f4..9ff6df7795e8 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -27,7 +27,7 @@
 }:
 stdenv.mkDerivation rec {
   pname = "curl-impersonate";
-  version = "1.4.2";
+  version = "1.4.3";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "lexiforest";
     repo = "curl-impersonate";
     tag = "v${version}";
-    hash = "sha256-c24KaYc0cH6b+92kg02mMtTp7ZVu36LeDpW5xjxuzk4=";
+    hash = "sha256-HMJqc7eoV8+Dn19mOfWaQsNYtWmFDSYNIJOrWGUlGBw=";
   };
 
   # Disable blanket -Werror to fix build on `gcc-13` related to minor
