From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xandikos: 0.4.9 -> 0.4.11
Date: Fri, 23 Oct 2026 13:39:49 +0000
Message-ID: <577872.patch.0ada4344cf2d@nixpkgs.nixlore.dev>
In-Reply-To: <577872@nixpkgs.nixlore.dev>
References: <577872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577872/commits/0ada4344cf2dcf4361eb8605d7dfded2628bb94f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xandikos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xandikos/package.nix b/pkgs/by-name/xa/xandikos/package.nix
index 00d841b89593..ccd0709ef52d 100644
--- a/pkgs/by-name/xa/xandikos/package.nix
+++ b/pkgs/by-name/xa/xandikos/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "xandikos";
-  version = "0.4.9";
+  version = "0.4.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "xandikos";
     tag = "v${version}";
-    hash = "sha256-eZO0AFHJx+sdjWqQDvRNKxze74/y+x3Ox3xaNz7DbM8=";
+    hash = "sha256-dbTh01ItL69pE4xLWz5IFIGpN1TWjh5VkuGgGmgXwoY=";
   };
 
   build-system = with python3Packages; [
