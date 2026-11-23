From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackit-cli: 0.77.2 -> 0.78.0
Date: Mon, 23 Nov 2026 20:44:59 +0000
Message-ID: <592253.patch.db335144f8e6@nixpkgs.nixlore.dev>
In-Reply-To: <592253@nixpkgs.nixlore.dev>
References: <592253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592253/commits/db335144f8e627d5c4f9bf285736ab05789b33a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stackit-cli/package.nix b/pkgs/by-name/st/stackit-cli/package.nix
index b00d6009732a..f3003637f7c6 100644
--- a/pkgs/by-name/st/stackit-cli/package.nix
+++ b/pkgs/by-name/st/stackit-cli/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "stackit-cli";
-  version = "0.77.2";
+  version = "0.78.0";
 
   src = fetchFromGitHub {
     owner = "stackitcloud";
     repo = "stackit-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TMBfroBeVLSgvGnEuNT1LwFa0qhwD2Wq/KlGyXFvoHQ=";
+    hash = "sha256-YRwuLB2rm9SUzt/bt7ahmCU9IGrsntOHlvVPz3+BMxg=";
   };
 
-  vendorHash = "sha256-tvpe04Xdecd1+wv5c0P8CdAwJLlhUNnaCup2niCVHVQ=";
+  vendorHash = "sha256-Ecrqe7dJqOVrVj7N1xELLZufWnsDKxJWSchigtwQJEc=";
 
   subPackages = [ "." ];
 
