From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-frr-exporter: 1.10.0 -> 1.12.0
Date: Fri, 06 Mar 2026 13:16:16 +0000
Message-ID: <497218.patch.4506bc0fe7e9@nixpkgs.nixlore.dev>
In-Reply-To: <497218@nixpkgs.nixlore.dev>
References: <497218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497218/commits/4506bc0fe7e9c188f7bbfa7bbb4baf03da096128
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-frr-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-frr-exporter/package.nix b/pkgs/by-name/pr/prometheus-frr-exporter/package.nix
index 043d77e076bc..5bca4964a737 100644
--- a/pkgs/by-name/pr/prometheus-frr-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-frr-exporter/package.nix
@@ -5,17 +5,17 @@
 }:
 
 let
-  version = "1.10.0";
+  version = "1.12.0";
   src = fetchFromGitHub {
     owner = "tynany";
     repo = "frr_exporter";
     rev = "v${version}";
-    hash = "sha256-Q8OrFmj54Tvn283ZbFc+R/g3cJw5ypAvV+Qbf/6BsmM=";
+    hash = "sha256-FOFg5+Z6GTwVcoQhJclkhgScZDdoA7jIs005qhHN3Wc=";
   };
 in
 buildGoModule {
   pname = "prometheus-frr-exporter";
-  vendorHash = "sha256-Z4miOR9gmZlYR/VAbMY6SLZJrzBEpuJbnrIJ3ObaZ/Y=";
+  vendorHash = "sha256-u+hiwMVS+BHCiTVFQDbJzmsgSmY+RyInP6hPSiqKBpo=";
   inherit src version;
 
   ldflags = [
