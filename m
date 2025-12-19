From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmidecode: 3.6 -> 3.7
Date: Fri, 19 Dec 2025 14:06:13 +0000
Message-ID: <472394.patch.6e102b8f635a@nixpkgs.nixlore.dev>
In-Reply-To: <472394@nixpkgs.nixlore.dev>
References: <472394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472394/commits/6e102b8f635ac87834be13ae9a1a498f41b522e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmidecode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dmidecode/package.nix b/pkgs/by-name/dm/dmidecode/package.nix
index 5f0d77d2a058..aa1ef9a3757f 100644
--- a/pkgs/by-name/dm/dmidecode/package.nix
+++ b/pkgs/by-name/dm/dmidecode/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dmidecode";
-  version = "3.6";
+  version = "3.7";
 
   src = fetchurl {
     url = "mirror://savannah/dmidecode/dmidecode-${version}.tar.xz";
-    sha256 = "sha256-5Axl8+w9r+Ma2DSaTvGpcSLTj2UATtZldeGo1XXdi64=";
+    sha256 = "sha256-LDrtEshaHmqUENQG1eQXxFVGbcG8fIkni7Ms98rZHoo=";
   };
 
   makeFlags = [
