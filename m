From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alistral: 0.6.10 -> 0.7.0
Date: Mon, 07 Dec 2026 04:26:15 +0000
Message-ID: <598596.patch.5ebf71cde5c6@nixpkgs.nixlore.dev>
In-Reply-To: <598596@nixpkgs.nixlore.dev>
References: <598596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598596/commits/5ebf71cde5c6bfa1591b02227d86474bfb8d1bd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alistral/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alistral/package.nix b/pkgs/by-name/al/alistral/package.nix
index 7e0c5554b9e8..4b9126e7d050 100644
--- a/pkgs/by-name/al/alistral/package.nix
+++ b/pkgs/by-name/al/alistral/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alistral";
-  version = "0.6.10";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "RustyNova016";
     repo = "Alistral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G/DC2JtdnElm1iQf2TLWroej8eNsRAb9ZoeDYrEMdJg=";
+    hash = "sha256-ttvcZCicR4qa9RBQimTMKXYjc4ULhtmgJR9g18VlW9I=";
   };
 
-  cargoHash = "sha256-77NF6t1WMHi7wtbJf1NjyYoj4amXh69/AJvFT/aEsQY=";
+  cargoHash = "sha256-yjvEhbDm19qSsHUotvYRx5cw2nmpZTusOc4vO8hBjEo=";
 
   buildNoDefaultFeatures = true;
   # Would be cleaner with an "--all-features" option
