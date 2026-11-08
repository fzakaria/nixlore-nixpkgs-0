From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-dashboard-linter: 0.3.0 -> 0.5.2
Date: Sun, 08 Nov 2026 20:58:00 +0000
Message-ID: <585103.patch.07a6bfc63352@nixpkgs.nixlore.dev>
In-Reply-To: <585103@nixpkgs.nixlore.dev>
References: <585103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585103/commits/07a6bfc6335278bb7edc915a23ff0c69f9fd45e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-dashboard-linter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-dashboard-linter/package.nix b/pkgs/by-name/gr/grafana-dashboard-linter/package.nix
index 10245a50bdaa..62e2897255f5 100644
--- a/pkgs/by-name/gr/grafana-dashboard-linter/package.nix
+++ b/pkgs/by-name/gr/grafana-dashboard-linter/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana-dashboard-linter";
-  version = "0.3.0";
+  version = "0.5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "dashboard-linter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vKdfjlDZokVOd3tUlhMMRd9VXOrI5wBmxo1sjKcElZY=";
+    hash = "sha256-Bh/fbhfrZ0sLkOLXuywFxd5yLPMoFGiHaGw3tH2UgaQ=";
   };
 
-  vendorHash = "sha256-rWJqlsmGoCVhEbt0ersZP5RFaKcG0xq5jHy4Tm7SoU0=";
+  vendorHash = "sha256-BBICQVSZuCQ4O5m0rv0Vtka3vSJpzsHnghErhDTrZB4=";
 
   ldflags = [ "-s" ];
 
