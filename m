From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dutctl: 1.0.0-alpha.4-unstable-2026-09-29 -> 1.0.0-beta.2-unstable-2026-11-24
Date: Sun, 11 Oct 2026 11:34:27 +0000
Message-ID: <572778.patch.539f25404e2d@nixpkgs.nixlore.dev>
In-Reply-To: <572778@nixpkgs.nixlore.dev>
References: <572778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572778/commits/539f25404e2d1138e2eca09b93bc36e594a6b4ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dutctl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/du/dutctl/package.nix b/pkgs/by-name/du/dutctl/package.nix
index 26f0227d9678..e6d160d024a1 100644
--- a/pkgs/by-name/du/dutctl/package.nix
+++ b/pkgs/by-name/du/dutctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dutctl";
-  version = "1.0.0-alpha.4-unstable-2026-09-29";
+  version = "1.0.0-beta.2-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "BlindspotSoftware";
     repo = "dutctl";
-    rev = "f2d2aec5ad1f54b4380ab2b1d8c3aa4d270fd5d5";
-    hash = "sha256-SbPOoaH0qOJMYEX73RxQuY0vwnMiw2Aez2BN3Eb0kr8=";
+    rev = "fc8942cbcfef528eab50d45358e6ecc3e498be51";
+    hash = "sha256-tfHqqalGXqkxQE4h3TimbX5TGw7WOlqjt4ZrZXVfpWc=";
   };
 
-  vendorHash = "sha256-trdOZfYUbw11/OT168WYyYGkwXkosSnL8h8z3tN9um0=";
+  vendorHash = "sha256-QiKd6Lxb+oj6Z5om9nPJHSg2QDumyS5RlXfsXScnmLM=";
 
   ldflags = [
     "-s"
