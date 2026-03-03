From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-statsd-exporter: 0.28.0 -> 0.31.0
Date: Tue, 03 Mar 2026 08:33:06 +0000
Message-ID: <496141.patch.48cc27cb09de@nixpkgs.nixlore.dev>
In-Reply-To: <496141@nixpkgs.nixlore.dev>
References: <496141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496141/commits/48cc27cb09de573f7137a2035855b07c9680a4ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-statsd-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-statsd-exporter/package.nix b/pkgs/by-name/pr/prometheus-statsd-exporter/package.nix
index d57e78b68df7..a1a6826cfd30 100644
--- a/pkgs/by-name/pr/prometheus-statsd-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-statsd-exporter/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "statsd_exporter";
-  version = "0.28.0";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "statsd_exporter";
     rev = "v${version}";
-    hash = "sha256-h58yD+jmvUCvYsJqNcBSR1f+5YgDyMbLDd3I0HW9/kA=";
+    hash = "sha256-6t2j8jzvxhtSPzo0QBFqggMiZk/vcKRiWeRhV8jZqjk=";
   };
 
   ldflags =
@@ -29,7 +29,7 @@ buildGoModule rec {
       "-X ${t}.BuildDate=unknown"
     ];
 
-  vendorHash = "sha256-QKDvoctvvdijQ+ZlClqTyJZfDzqAIikAwOQds9+NQIc=";
+  vendorHash = "sha256-iMRqQ77KbOaxSneMRm1ihcqqprxcw/azeyOOyR4Fu0Q=";
 
   meta = {
     description = "Receives StatsD-style metrics and exports them to Prometheus";
