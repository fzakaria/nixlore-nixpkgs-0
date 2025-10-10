From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulsarctl: 4.0.4.3 -> 5.0.0.110
Date: Fri, 10 Oct 2025 18:16:14 +0000
Message-ID: <450748.patch.963e581279fd@nixpkgs.nixlore.dev>
In-Reply-To: <450748@nixpkgs.nixlore.dev>
References: <450748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450748/commits/963e581279fdbabb6393cb4fd65dc4f658185875
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulsarctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulsarctl/package.nix b/pkgs/by-name/pu/pulsarctl/package.nix
index 8e35378991fe..a73d6b80deac 100644
--- a/pkgs/by-name/pu/pulsarctl/package.nix
+++ b/pkgs/by-name/pu/pulsarctl/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule rec {
   pname = "pulsarctl";
-  version = "4.0.4.3";
+  version = "5.0.0.110";
 
   src = fetchFromGitHub {
     owner = "streamnative";
     repo = "pulsarctl";
     rev = "v${version}";
-    hash = "sha256-acNd3nF1nHkYlw7tPoD01IjEc97dLvyAZ7yC1UDWN7s=";
+    hash = "sha256-0CWywoaSbQGMK/nD1kebprDZAoJa4Mas9ArWIqCVclo=";
   };
 
-  vendorHash = "sha256-AruXsUIKeUMcojf0XF1ZEaZ2LlXDwCp2n82RN5e0Rj8=";
+  vendorHash = "sha256-Frjcow5Bxgj5MeKcj3IdmyT6DCJwV3ISOdTzJ/2rTM8=";
 
   nativeBuildInputs = [ installShellFiles ];
 
