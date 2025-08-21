From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scheherazade-new: 4.300 -> 4.400
Date: Thu, 21 Aug 2025 19:25:25 +0000
Message-ID: <435642.patch.40ba2715d90f@nixpkgs.nixlore.dev>
In-Reply-To: <435642@nixpkgs.nixlore.dev>
References: <435642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435642/commits/40ba2715d90f4ca2697003bd94bda0846fae3b96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scheherazade/package.nix | 1 +
 pkgs/top-level/all-packages.nix          | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scheherazade/package.nix b/pkgs/by-name/sc/scheherazade/package.nix
index 9c40b1a2d3e5..944c00a78a4c 100644
--- a/pkgs/by-name/sc/scheherazade/package.nix
+++ b/pkgs/by-name/sc/scheherazade/package.nix
@@ -13,6 +13,7 @@ let
       "3.300" = "sha256-LaaA6DWAE2dcwVVX4go9cJaiuwI6efYbPk82ym3W3IY=";
       "4.000" = "sha256-FhgHlHCfojIl3Y11EDYhNTmLYwQ60OrwnA9nbZbZGJE=";
       "4.300" = "sha256-djUZyBJaX6cFG4SYn+HIldNhRQ4Hg+Jt3uDfYzo9H5o=";
+      "4.400" = "sha256-76CQvy17lvzjVFICtrGU4DdT6u1nSPdSNkec2FcTwGw=";
     }
     ."${version}";
   pname = "scheherazade${lib.optionalString new "-new"}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 556b25890efd..10496172907f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11351,7 +11351,7 @@ with pkgs;
       { useQt5 = true; };
 
   scheherazade-new = scheherazade.override {
-    version = "4.300";
+    version = "4.400";
   };
 
   inherit (callPackages ../data/fonts/gdouros { })
