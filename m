From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiv2: 0.28.7 -> 0.28.8
Date: Tue, 03 Mar 2026 10:52:44 +0000
Message-ID: <496173.patch.7a2c56c824a1@nixpkgs.nixlore.dev>
In-Reply-To: <496173@nixpkgs.nixlore.dev>
References: <496173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496173/commits/7a2c56c824a1b840684512666cd71376468cb67f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 383f43a81280450c9f5e7c33bae3b6dedfe69c7c)
---
 pkgs/by-name/ex/exiv2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exiv2/package.nix b/pkgs/by-name/ex/exiv2/package.nix
index 83aaab70b309..4c9b1e1ef6e2 100644
--- a/pkgs/by-name/ex/exiv2/package.nix
+++ b/pkgs/by-name/ex/exiv2/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation rec {
   pname = "exiv2";
-  version = "0.28.7";
+  version = "0.28.8";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     owner = "exiv2";
     repo = "exiv2";
     tag = "v${version}";
-    hash = "sha256-a7nPjDjTcwsQeypARvy2rRsv9jpasSSxSyCTLWNDDtA=";
+    hash = "sha256-9Qe+lNBO24qQyKDXe7RMCqoDa61iha2QFhRpLJlCSMo=";
   };
 
   nativeBuildInputs = [
