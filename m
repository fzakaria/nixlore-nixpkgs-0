From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-tibber-exporter: 3.10.2 -> 3.11.0
Date: Mon, 16 Nov 2026 23:32:55 +0000
Message-ID: <589233.patch.7e4eef94b39e@nixpkgs.nixlore.dev>
In-Reply-To: <589233@nixpkgs.nixlore.dev>
References: <589233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589233/commits/7e4eef94b39e0b8585baf04b5738e556582f2891
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-tibber-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
index 5ea742174153..d19f68f02835 100644
--- a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "prometheus-tibber-exporter";
-  version = "3.10.2";
+  version = "3.11.0";
 
   src = fetchFromGitHub {
     owner = "terjesannum";
     repo = "tibber-exporter";
     tag = "tibber-exporter-${finalAttrs.version}";
-    hash = "sha256-by7/c2a/8jM4ShoeQnYC+L+EVLk2NwQoRTAMiZZcMn0=";
+    hash = "sha256-ImVACl7p7PBLYwFJCpk66sm7KLTuQdOupZVKdvSqYuE=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
   ];
 
-  vendorHash = "sha256-rjM2M9auiyFvGcq/D8N5YPoFOPeC9r1Y1JPssT7nvew=";
+  vendorHash = "sha256-hYRna6NaBbRW6jYLB6ioOjsesjFMaJUKMm9MD2p4XaM=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
