From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turnon: 2.7.4 -> 2.8.2
Date: Wed, 10 Sep 2025 21:24:19 +0000
Message-ID: <441894.patch.b0df149bdd14@nixpkgs.nixlore.dev>
In-Reply-To: <441894@nixpkgs.nixlore.dev>
References: <441894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441894/commits/b0df149bdd14b53134fa22433544e512ac8c2011
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turnon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
index 69f4ee1e4974..205d4837de60 100644
--- a/pkgs/by-name/tu/turnon/package.nix
+++ b/pkgs/by-name/tu/turnon/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "2.7.4";
+  version = "2.8.2";
 in
 rustPlatform.buildRustPackage {
   pname = "turnon";
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage {
     owner = "swsnr";
     repo = "turnon";
     rev = "v${version}";
-    hash = "sha256-RTLFajUMJHZoXKhy83G3c7a2fZ+P6CZXadFpbcPFLY8=";
+    hash = "sha256-5L7Ewvh1XOPto4shLUFpfOrYWcY4qJQ7ndUI3Yr9T2M=";
   };
 
-  cargoHash = "sha256-8vqsQPbl3c2++8T5bjDjAWzm00qSDogT1YaumOC7qzk=";
+  cargoHash = "sha256-Cuv7rJ+/l6vG0hkdMzxVVMpZS8OqM8FCrCl8ypSvyiI=";
 
   doCheck = true;
 
