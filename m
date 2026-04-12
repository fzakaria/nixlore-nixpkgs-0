From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-influxdb-exporter: 0.12.0 -> 0.12.1
Date: Sun, 12 Apr 2026 19:11:00 +0000
Message-ID: <509343.patch.d8a4c4c0ce20@nixpkgs.nixlore.dev>
In-Reply-To: <509343@nixpkgs.nixlore.dev>
References: <509343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509343/commits/d8a4c4c0ce208cf6d9a51324ae50bd8e668f8fd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-influxdb-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-influxdb-exporter/package.nix b/pkgs/by-name/pr/prometheus-influxdb-exporter/package.nix
index 299d9f1e403c..c382319158cc 100644
--- a/pkgs/by-name/pr/prometheus-influxdb-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-influxdb-exporter/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule rec {
   pname = "influxdb_exporter";
-  version = "0.12.0";
+  version = "0.12.1";
   rev = "v${version}";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "prometheus";
     repo = "influxdb_exporter";
-    hash = "sha256-O3cH7fX29tr/rhsovoYnmTL6CE+sZQKGNj4mq1IV/5U=";
+    hash = "sha256-qsZZoBXhh6lfYqh2uuIyOKGyL8u8IK8Gqgmm7cXzQdw=";
   };
 
-  vendorHash = "sha256-RCf52lHpF4alljH/CNhCg+zgfvlYbO5WT2rFX63fyyo=";
+  vendorHash = "sha256-NhodCQVFa/5jxhfdFRe2vxuw8dlSKipfxbzD6NF/Q5w=";
 
   ldflags = [
     "-s"
