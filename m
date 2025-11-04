From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crowdsec: 1.7.2 -> 1.7.4
Date: Tue, 04 Nov 2025 09:41:20 +0000
Message-ID: <458395.patch.0987ccc927af@nixpkgs.nixlore.dev>
In-Reply-To: <458395@nixpkgs.nixlore.dev>
References: <458395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458395/commits/0987ccc927af735ef168b6ad03f38ee3147c3dcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crowdsec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crowdsec/package.nix b/pkgs/by-name/cr/crowdsec/package.nix
index b0aed58f0c93..95c06f845655 100644
--- a/pkgs/by-name/cr/crowdsec/package.nix
+++ b/pkgs/by-name/cr/crowdsec/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "crowdsec";
-  version = "1.7.2";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "crowdsecurity";
     repo = "crowdsec";
     tag = "v${version}";
-    hash = "sha256-f0SxOXxXqKft3Nnf9y7itpPXJOjBrEpImbPANFNx4BM=";
+    hash = "sha256-GFnzPv64czSgm1v8pu2Wbyq2nnbusA0q5wSkxHqIGq0=";
   };
 
-  vendorHash = "sha256-v1UECFfgx1zFCzSyazxFRWMP/0fayVnrC+pJHio5z+Q=";
+  vendorHash = "sha256-gqD/oZ1wzcOukBkqmwItAqz44CGVRkRjDdWvywNOSFQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
