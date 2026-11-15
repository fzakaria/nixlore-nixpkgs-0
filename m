From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebeat8: 8.19.24 -> 8.19.26
Date: Sun, 15 Nov 2026 04:35:45 +0000
Message-ID: <588466.patch.1b18fff7d715@nixpkgs.nixlore.dev>
In-Reply-To: <588466@nixpkgs.nixlore.dev>
References: <588466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588466/commits/1b18fff7d715cd40767a558497938933df764920
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebeat8/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/filebeat8/package.nix b/pkgs/by-name/fi/filebeat8/package.nix
index 4ba450bd33de..5510c22a0091 100644
--- a/pkgs/by-name/fi/filebeat8/package.nix
+++ b/pkgs/by-name/fi/filebeat8/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "filebeat";
-  version = "8.19.24";
+  version = "8.19.26";
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "beats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rkfXw2Qhf/cp/p1LgHrtDzE2pxNZlYktcsG7GeP5/3A=";
+    hash = "sha256-IpQ5e7aaKlTzuNgoqQzuF79WCP5c7UzOjDZ89xcKOUI=";
   };
 
   proxyVendor = true; # darwin/linux hash mismatch
 
-  vendorHash = "sha256-9j31ffbzDKGDiXLqo+hSukggl9rldKDLYYRvSFI6Jaw=";
+  vendorHash = "sha256-t50qaklDm+FLF2eq30mrbEltPDcmn9SnqjPCJGeaSIw=";
 
   subPackages = [ "filebeat" ];
 
