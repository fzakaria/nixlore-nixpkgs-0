From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgcf: 2.3.0 -> 2.3.1
Date: Mon, 12 Oct 2026 03:17:27 +0000
Message-ID: <573054.patch.a278b9841ae8@nixpkgs.nixlore.dev>
In-Reply-To: <573054@nixpkgs.nixlore.dev>
References: <573054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573054/commits/a278b9841ae88f3279785ef01bf48cb5587b3994
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wgcf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wg/wgcf/package.nix b/pkgs/by-name/wg/wgcf/package.nix
index 2cd96a6a7bb8..0fa40fcabd1a 100644
--- a/pkgs/by-name/wg/wgcf/package.nix
+++ b/pkgs/by-name/wg/wgcf/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "wgcf";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "ViRb3";
     repo = "wgcf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zBU34dKCmXCo7e5Xsl7pDX0XsRIt9rmGWXRa46A2/2E=";
+    hash = "sha256-NfdVtfZ9W3RTTRX72w7xbhl55QTW/U205wfuFE1OifE=";
   };
 
   subPackages = ".";
 
-  vendorHash = "sha256-tQlQrad4YsbwkegxxoKw0YAg4qDS2SxW+KenLF3FyHc=";
+  vendorHash = "sha256-B8D/G2oxBlCcAxt0L38Z7s3YxC3sXRdSzoobGN2m+jk=";
 
   meta = {
     description = "Cross-platform, unofficial CLI for Cloudflare Warp";
