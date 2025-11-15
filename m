From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tunwg: 24.09.18+760ee81 -> 25.11.15+bbd247b
Date: Sat, 15 Nov 2025 08:35:17 +0000
Message-ID: <461848.patch.4a8417a8bf0c@nixpkgs.nixlore.dev>
In-Reply-To: <461848@nixpkgs.nixlore.dev>
References: <461848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461848/commits/4a8417a8bf0c9f9cecd7e4063ca1c8f35bdea890
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tunwg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tunwg/package.nix b/pkgs/by-name/tu/tunwg/package.nix
index 3616c023fea8..637ea2321748 100644
--- a/pkgs/by-name/tu/tunwg/package.nix
+++ b/pkgs/by-name/tu/tunwg/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tunwg";
-  version = "24.09.18+760ee81";
+  version = "25.11.15+bbd247b";
 
   src = fetchFromGitHub {
     owner = "ntnj";
     repo = "tunwg";
     rev = "v${version}";
-    hash = "sha256-+vgl7saHp1Co35nkxQ+IhqYr6GdGd0JIFEFrezQd5Yo=";
+    hash = "sha256-1NWxVrah3AJPgFxaWJomEs4SAt0Eql3rXG1AaClJMkY=";
   };
 
-  vendorHash = "sha256-5BJFAnsmx6lbGQTx/6dIdcsETsllCr6C3wPbB2Gvj5Y=";
+  vendorHash = "sha256-qYSSqynT+XLK5Gb3X9dmAbGKxTTN0C71p6QtrlovgJY=";
 
   ldflags = [
     "-s"
