From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dos2unix: 7.5.5 -> 7.5.7
Date: Tue, 10 Nov 2026 14:16:42 +0000
Message-ID: <586113.patch.ecfc7be48ff8@nixpkgs.nixlore.dev>
In-Reply-To: <586113@nixpkgs.nixlore.dev>
References: <586113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586113/commits/ecfc7be48ff85d9453cf395960b9bc648f0a8cc2
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dos2unix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
index fa38f8084182..e3b35a2ba3be 100644
--- a/pkgs/by-name/do/dos2unix/package.nix
+++ b/pkgs/by-name/do/dos2unix/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dos2unix";
-  version = "7.5.5";
+  version = "7.5.7";
 
   src = fetchurl {
     urls = [
       "https://waterlander.net/dos2unix/files/dos2unix-${finalAttrs.version}.tar.gz"
       "mirror://sourceforge/project/dos2unix/dos2unix/${finalAttrs.version}/dos2unix-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-dfaSuEhMjCRXmi/9h98WuclCjtlUl+M5OiHRugaXrDM=";
+    hash = "sha256-Zp7icSCucVifY4/joWfW6lT4Yz9asbKCVRvXp8lRDfo=";
   };
 
   nativeBuildInputs = [
