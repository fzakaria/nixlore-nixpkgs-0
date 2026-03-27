From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-pve-exporter: 3.8.1 -> 3.8.2
Date: Fri, 27 Mar 2026 16:31:52 +0000
Message-ID: <504148.patch.d7d8438aca09@nixpkgs.nixlore.dev>
In-Reply-To: <504148@nixpkgs.nixlore.dev>
References: <504148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504148/commits/d7d8438aca09f7699b875e3770e510a0e7248966
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pve-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
index 2babdac3d4ea..1c375b5337dc 100644
--- a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
@@ -7,12 +7,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "prometheus_pve_exporter";
-  version = "3.8.1";
+  version = "3.8.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-aETUp6ygYvaa9BEFuT1fiQGgdJrslBkQHOMOrcr2Bgc=";
+    hash = "sha256-fHXWX4gaoP/DRkBw4HEAveUSdRCd4BJCElvGbaSf1TU=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
