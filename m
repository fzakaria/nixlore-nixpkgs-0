From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-chrony-exporter: fix homepage
Date: Sun, 14 Dec 2025 18:18:17 +0000
Message-ID: <470807.patch.4190ae65817f@nixpkgs.nixlore.dev>
In-Reply-To: <470807@nixpkgs.nixlore.dev>
References: <470807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470807/commits/4190ae65817f1595435a750de901a3fef54b503c
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-chrony-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
index 276bc19a58b8..138dc46fc8ce 100644
--- a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
@@ -48,7 +48,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/superq/chrony_exporter/releases/tag/v${finalAttrs.version}";
-    homepage = "https://github.com/superq/chrony";
+    homepage = "https://github.com/SuperQ/chrony_exporter";
     description = "Prometheus exporter for the chrony NTP service";
     license = lib.licenses.asl20;
     mainProgram = "chrony_exporter";
