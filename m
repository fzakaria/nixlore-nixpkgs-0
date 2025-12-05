From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-qbittorrent-exporter: 1.12.1 -> 1.13.0
Date: Fri, 05 Dec 2025 03:05:32 +0000
Message-ID: <467983.patch.38156a8b923e@nixpkgs.nixlore.dev>
In-Reply-To: <467983@nixpkgs.nixlore.dev>
References: <467983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467983/commits/38156a8b923e859dbd53a8d35bf931a0ab793e33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
index f3ddde0e40e4..08b3c0e5969c 100644
--- a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
@@ -6,17 +6,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-qbittorrent-exporter";
-  version = "1.12.1";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "martabal";
     repo = "qbittorrent-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9J4nGG52M7SSeXigLBJK/dqXRvSpPqOGRJ8BQx7+1eU=";
+    hash = "sha256-ivHTGj2+6c23KW5aT5a8NFzUxV13u0y9UnHttZYTkuA=";
   };
   sourceRoot = "${finalAttrs.src.name}/src";
 
-  vendorHash = "sha256-jJmhRnjioeTq9Uol0lYLChPi4O1D9JnGqN7q1XK36yE=";
+  vendorHash = "sha256-FHKt2QpvianVVbAJUcaou/+Ok69a8NbkM7ymVgxUi0I=";
 
   ldflags = [
     "-s"
