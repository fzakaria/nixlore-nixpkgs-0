From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nelm: 1.27.0 -> 1.30.2
Date: Tue, 15 Sep 2026 19:44:35 +0000
Message-ID: <563675.patch.0c7da16c629a@nixpkgs.nixlore.dev>
In-Reply-To: <563675@nixpkgs.nixlore.dev>
References: <563675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563675/commits/0c7da16c629a09e5c9add890c4bac6068998deb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nelm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nelm/package.nix b/pkgs/by-name/ne/nelm/package.nix
index acfff56ec2f7..4923b87ef58f 100644
--- a/pkgs/by-name/ne/nelm/package.nix
+++ b/pkgs/by-name/ne/nelm/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nelm";
-  version = "1.27.0";
+  version = "1.30.2";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "nelm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+8xumcvtnlS+uWkeFTx7omSTaJW7h7bDtzibCwT/Uuk=";
+    hash = "sha256-fvTt2pkjXPO1fsG6bfn6PKP6whNLpWrh2HIGE6aaHX0=";
   };
 
-  vendorHash = "sha256-rIiphGjE/a5IwF6Fkk3Ffq36AfEkfAZb12ZljlYP6X4=";
+  vendorHash = "sha256-ddI1TFqz4tVJnExZkxpPSVIU4XUFo7S/sWGdcT0OGAE=";
 
   subPackages = [ "cmd/nelm" ];
 
