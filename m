From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homer: 26.11.2 -> 26.11.4
Date: Wed, 25 Nov 2026 04:02:10 +0000
Message-ID: <592808.patch.50baaf0504dd@nixpkgs.nixlore.dev>
In-Reply-To: <592808@nixpkgs.nixlore.dev>
References: <592808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592808/commits/50baaf0504dd76550695086a53aece6568498b90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index 4318fb76e587..9bb4b5fa4e95 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -13,13 +13,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "homer";
-  version = "26.11.2";
+  version = "26.11.4";
 
   src = fetchFromGitHub {
     owner = "bastienwirtz";
     repo = "homer";
     rev = "v${version}";
-    hash = "sha256-JLroN80y+V48V7BaXSOH3tgMRDuBfU/alw/yBG7K5rs=";
+    hash = "sha256-1Gxu+ZyLwS4dhoZ5AiBDP5HT0HOOp4ZjD+mjwwsz3XQ=";
   };
 
   pnpmDeps = fetchPnpmDeps {
