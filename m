From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-collectd-exporter: 0.7.0 -> 0.7.1
Date: Fri, 06 Mar 2026 02:05:56 +0000
Message-ID: <497049.patch.afe24a56f50c@nixpkgs.nixlore.dev>
In-Reply-To: <497049@nixpkgs.nixlore.dev>
References: <497049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497049/commits/afe24a56f50ce0972c1eb67a822831e6cd129a1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-collectd-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-collectd-exporter/package.nix b/pkgs/by-name/pr/prometheus-collectd-exporter/package.nix
index 8b8f5723344f..655f5adfa369 100644
--- a/pkgs/by-name/pr/prometheus-collectd-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-collectd-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "collectd-exporter";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "collectd_exporter";
     rev = "v${version}";
-    sha256 = "sha256-MxgHJ9+e94ReY/8ISPfGEX9Z9ZHDyNsV0AqlPfsjXvc=";
+    sha256 = "sha256-cKwyEWtnyXah5pKSY16Omba0MkkP/76xpfe43KAYrbc=";
   };
 
-  vendorHash = "sha256-kr8mHprIfXc/Yj/w2UKBkqIYZHmWtBLjqYDvKSXlozQ=";
+  vendorHash = "sha256-QGN8Ke761fTi2GzwdicMPWUIJNgBrEje2ifdJ5FymF4=";
 
   ldflags = [
     "-s"
