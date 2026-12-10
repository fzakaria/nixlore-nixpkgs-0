From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-gerbil: 1.6.0 -> 1.6.1
Date: Thu, 10 Dec 2026 22:53:09 +0000
Message-ID: <600539.patch.0e38356349ba@nixpkgs.nixlore.dev>
In-Reply-To: <600539@nixpkgs.nixlore.dev>
References: <600539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600539/commits/0e38356349baa7cf040dfc2937a3a943f12d194d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-gerbil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-gerbil/package.nix b/pkgs/by-name/fo/fosrl-gerbil/package.nix
index e8bc06eb59ed..ec8f2154a05d 100644
--- a/pkgs/by-name/fo/fosrl-gerbil/package.nix
+++ b/pkgs/by-name/fo/fosrl-gerbil/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gerbil";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "gerbil";
     tag = finalAttrs.version;
-    hash = "sha256-62ISLFBx49feyOV3XQxEh9TYf7oSsKCnFz2s9aOBQ78=";
+    hash = "sha256-y8XxPQ4n+J4INTppQzBvLh0uMIkylYSxy073alycZss=";
   };
 
-  vendorHash = "sha256-KZ0PKdfQ1sKKzurGue6Pc8H5ANnfkB87GEEDDAWwgBE=";
+  vendorHash = "sha256-1k5x7upLCi5u7ss7qmwLHTK942Q45Lbyy4zlx5F844Q=";
 
   # patch out the /usr/sbin/iptables
   postPatch = ''
