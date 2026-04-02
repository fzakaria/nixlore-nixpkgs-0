From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoofdpi: 1.2.1 -> 1.6.1
Date: Thu, 02 Apr 2026 20:07:44 +0000
Message-ID: <506113.patch.6e5939142bcc@nixpkgs.nixlore.dev>
In-Reply-To: <506113@nixpkgs.nixlore.dev>
References: <506113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506113/commits/6e5939142bcc26f7c47f9a7db7bc18f50b957051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoofdpi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
index d2769cc510c0..98b5daf4d7ba 100644
--- a/pkgs/by-name/sp/spoofdpi/package.nix
+++ b/pkgs/by-name/sp/spoofdpi/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "SpoofDPI";
-  version = "1.2.1";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "xvzc";
     repo = "SpoofDPI";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ybSrJzlC2lNAsUMS+3mwadGcrAN0YV0UF/Huua+2G68=";
+    hash = "sha256-uEdjOvStnWJnewd5ezab5tCiDd8AaQ4+89BK48opn+w=";
   };
 
-  vendorHash = "sha256-FcepbOIB3CvHmTPiGWXukPg41uueQQYdZeVKmzjRuwA=";
+  vendorHash = "sha256-KGNIeUpkPq0TeX7VbdkpcOuhaPtwHdcwkXkW7nBkiO0=";
 
   meta = {
     homepage = "https://github.com/xvzc/SpoofDPI";
