From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-unbound-exporter: 0.5.0 -> 0.6.0
Date: Tue, 28 Apr 2026 19:39:32 +0000
Message-ID: <514520.patch.ce55261030ef@nixpkgs.nixlore.dev>
In-Reply-To: <514520@nixpkgs.nixlore.dev>
References: <514520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514520/commits/ce55261030ef7a35c4462d4e14849bb0ce2ed5f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-unbound-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-unbound-exporter/package.nix b/pkgs/by-name/pr/prometheus-unbound-exporter/package.nix
index ac0a4e2e934c..34c88ffec3ad 100644
--- a/pkgs/by-name/pr/prometheus-unbound-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-unbound-exporter/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.5.0";
+  version = "0.6.0";
 in
 buildGoModule {
   pname = "unbound_exporter";
@@ -16,10 +16,10 @@ buildGoModule {
     owner = "letsencrypt";
     repo = "unbound_exporter";
     tag = "v${version}";
-    hash = "sha256-xVc6xES3YdKIaP6rwAzI0/RLoer7bcq7VAmfjYii8VI=";
+    hash = "sha256-XsiQGVYBEXM8DQtQWEA2wk/19TGGZaIBt7Vc4HHfIBY=";
   };
 
-  vendorHash = "sha256-6ZiBXQRsmlUU7h9Dvlb5WHnYAjrrhbw0rypP5ChoKPs=";
+  vendorHash = "sha256-2M7s9YPAFxCQcIgF+HDKu6kztHBvbl/S2BmaBngeBFI=";
 
   passthru.tests = {
     inherit (nixosTests.prometheus-exporters) unbound;
