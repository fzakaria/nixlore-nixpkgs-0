From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-pve-exporter: 3.8.2 -> 3.8.3
Date: Thu, 30 Apr 2026 15:20:02 +0000
Message-ID: <515094.patch.d65a4783f5ca@nixpkgs.nixlore.dev>
In-Reply-To: <515094@nixpkgs.nixlore.dev>
References: <515094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515094/commits/d65a4783f5ca4edf6de19e16ce4e6d96e5ce887b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pve-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
index 1c375b5337dc..181cd906eb1a 100644
--- a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
@@ -7,12 +7,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "prometheus_pve_exporter";
-  version = "3.8.2";
+  version = "3.8.3";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-fHXWX4gaoP/DRkBw4HEAveUSdRCd4BJCElvGbaSf1TU=";
+    hash = "sha256-dVawZB5oewu7sNj0lZ4koVia6gorjtxpSu66Lvl6XuE=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
