From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] ec2-api-tools: use https for sources
Date: Wed, 04 Mar 2026 13:14:49 +0000
Message-ID: <496560.patch.5b7e477e0fe5@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/5b7e477e0fe57d71e3394376f3d82f5c6e282045
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ec/ec2-api-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/ec2-api-tools/package.nix b/pkgs/by-name/ec/ec2-api-tools/package.nix
index 372ffd0e7d95..c324ffe9b3e3 100644
--- a/pkgs/by-name/ec/ec2-api-tools/package.nix
+++ b/pkgs/by-name/ec/ec2-api-tools/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = "1.7.5.1";
 
   src = fetchurl {
-    url = "http://s3.amazonaws.com/ec2-downloads/${pname}-${version}.zip";
+    url = "https://s3.amazonaws.com/ec2-downloads/${pname}-${version}.zip";
     sha256 = "sha256-hRq+MEA+4chqPr3d9bS//X70tYcRBTD+rfAJVNmuLzo=";
   };
 
