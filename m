From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-pve-exporter: 3.8.3 -> 3.12.0
Date: Mon, 25 May 2026 15:07:44 +0000
Message-ID: <524058.patch.6f64e1d3975b@nixpkgs.nixlore.dev>
In-Reply-To: <524058@nixpkgs.nixlore.dev>
References: <524058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524058/commits/6f64e1d3975bf149758f16cca2697ea300ccec4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pve-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
index 181cd906eb1a..be27f97e9603 100644
--- a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
@@ -7,12 +7,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "prometheus_pve_exporter";
-  version = "3.8.3";
+  version = "3.12.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dVawZB5oewu7sNj0lZ4koVia6gorjtxpSu66Lvl6XuE=";
+    hash = "sha256-okSPDq2iPo1VTTrCtDp+Dg5DgTUeDfmHmo0dH92CuPo=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
