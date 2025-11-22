From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] umu-launcher-unwrapped: 1.2.9 -> 1.3.0
Date: Sat, 22 Nov 2025 04:32:48 +0000
Message-ID: <463925.patch.8c7fd42030c8@nixpkgs.nixlore.dev>
In-Reply-To: <463925@nixpkgs.nixlore.dev>
References: <463925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463925/commits/8c7fd42030c87953872dea57a22f232151ac4889
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umu-launcher-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
index 8fd010e52852..1e29df3f704a 100644
--- a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
@@ -13,13 +13,13 @@
 }:
 python3Packages.buildPythonPackage rec {
   pname = "umu-launcher-unwrapped";
-  version = "1.2.9";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "Open-Wine-Components";
     repo = "umu-launcher";
     tag = version;
-    hash = "sha256-nqI2XmMS28dvYrgD9kh7Xc510CvG7ifIybj+HlrU3qI=";
+    hash = "sha256-ELFOffP3KabvyOu4Fl7Z4zvPhamZrmhuuqz1aTYdbnE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
