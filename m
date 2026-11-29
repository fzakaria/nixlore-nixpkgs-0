From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-bird-exporter: 1.7.1 -> 1.7.2
Date: Sun, 29 Nov 2026 14:03:41 +0000
Message-ID: <595042.patch.1a70540430b4@nixpkgs.nixlore.dev>
In-Reply-To: <595042@nixpkgs.nixlore.dev>
References: <595042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595042/commits/1a70540430b49d80edc6374b5d68672079a998d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 806d4b584b639c11166d6c27fc3488c3786aa959)
---
 pkgs/by-name/pr/prometheus-bird-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-bird-exporter/package.nix b/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
index 37aac2bf4e1f..c34069f89a61 100644
--- a/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "bird-exporter";
-  version = "1.7.1";
+  version = "1.7.2";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "czerwonk";
     repo = "bird_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7JAQogb5L5DaNrz4oHbPRlPiostSbNZZP12YpyvMJ3A=";
+    hash = "sha256-JwzC+XVHT91qRHSSk8ARwKhlz8wK88MB1SpJ0+Bb7cc=";
   };
 
-  vendorHash = "sha256-7LvXpLHaa1lXqULn4lDcPwg58Ue2RGFp7BM7ytQZPd8=";
+  vendorHash = "sha256-u5dNhZal7YwRYBaR4+1P5MloDzeIDVMRQhcm7Q+Lkeo=";
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) bird; };
 
