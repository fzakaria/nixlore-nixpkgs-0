From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nut-exporter: 3.2.5 -> 3.3.0
Date: Thu, 26 Nov 2026 23:08:38 +0000
Message-ID: <593897.patch.f87030028520@nixpkgs.nixlore.dev>
In-Reply-To: <593897@nixpkgs.nixlore.dev>
References: <593897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593897/commits/f87030028520243ed6139af469583cb41cc49e7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b56584af46e946c86fa1e07dd58f08659bd32eab)
---
 pkgs/by-name/pr/prometheus-nut-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nut-exporter/package.nix b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
index 2dab2e916119..cbded52f07a2 100644
--- a/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "nut-exporter";
-  version = "3.2.5";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "DRuggeri";
     repo = "nut_exporter";
     rev = "v${version}";
-    sha256 = "sha256-et1XCKpjyhr7yY24t8xBSRzh9nAmIG6bdjgbI1LuJaE=";
+    sha256 = "sha256-ZbX5gHQhIVFzxMlx4xZYaEHLuiMNvTmJ5puAjC2rgfw=";
   };
 
-  vendorHash = "sha256-cMZ4GSal03LIZi7ESr/sQx8zLHNepOTZGEEsdvsNhec=";
+  vendorHash = "sha256-tqlsqAgZzFOhyQkikHAWr/NyOGFDW6yh2iiK0zuyUbU=";
 
   meta = {
     description = "Prometheus exporter for Network UPS Tools";
