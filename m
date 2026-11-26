From: "Vonfry" <xinzhu@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime: 1.17.0 -> 1.18.0
Date: Thu, 26 Nov 2026 10:17:46 +0000
Message-ID: <593538.patch.3a0d6b0759fe@nixpkgs.nixlore.dev>
In-Reply-To: <593538@nixpkgs.nixlore.dev>
References: <593538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593538/commits/3a0d6b0759fe219e10b0a91fd6a414b628075132
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librime/package.nix b/pkgs/by-name/li/librime/package.nix
index 062e2fdd268a..999adddd3fb5 100644
--- a/pkgs/by-name/li/librime/package.nix
+++ b/pkgs/by-name/li/librime/package.nix
@@ -30,13 +30,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "librime";
-  version = "1.17.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "rime";
     repo = "librime";
     rev = finalAttrs.version;
-    sha256 = "sha256-HhmLA5W4+8BVGTozKCWCNhrXOIlRlLN/FiOBHKvUGcM=";
+    hash = "sha256-pMnGuDT6EHyipBZnFYk+FUnoDp7VbtWTholnRV1jnnA=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
