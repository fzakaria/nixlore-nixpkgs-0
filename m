From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nut-exporter: 3.2.5 -> 3.3.0
Date: Fri, 15 May 2026 13:20:17 +0000
Message-ID: <520439.patch.b56584af46e9@nixpkgs.nixlore.dev>
In-Reply-To: <520439@nixpkgs.nixlore.dev>
References: <520439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520439/commits/b56584af46e946c86fa1e07dd58f08659bd32eab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nut-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nut-exporter/package.nix b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
index 6edc92ca6ee1..31c2a15ca6fd 100644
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
