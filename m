From: "Chenglun Hu" <chenglunhu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc2go: 0.12.1 -> 0.12.2
Date: Tue, 26 May 2026 04:00:05 +0000
Message-ID: <524299.patch.50547a427254@nixpkgs.nixlore.dev>
In-Reply-To: <524299@nixpkgs.nixlore.dev>
References: <524299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524299/commits/50547a4272543452841acf2254d42ba838dd9a6e
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doc2go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/doc2go/package.nix b/pkgs/by-name/do/doc2go/package.nix
index 4e7797cf4dd7..6354b1fdf978 100644
--- a/pkgs/by-name/do/doc2go/package.nix
+++ b/pkgs/by-name/do/doc2go/package.nix
@@ -6,15 +6,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "doc2go";
-  version = "0.12.1";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "abhinav";
     repo = "doc2go";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-q3er94/WLCqXIOQaj7Kdty7yIuaLO7qXt6GiGxIxrPQ=";
+    hash = "sha256-H9x4qMYHwox4ceWj1fx/YzD/j4n5+ncMXfoq94SPivo=";
   };
-  vendorHash = "sha256-4s9gVjx+qiBRmL4abBN3FPuH4iMUapIQr1nwN40VmRQ=";
+  vendorHash = "sha256-oV0XSNyR+1WapDvDCdGa67DDb1oDREIuHLu0vEu2/eI=";
 
   ldflags = [
     "-s"
