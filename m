From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] prometheus-nut-exporter: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:26 +0000
Message-ID: <578179.patch.7949fe850f6c@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/7949fe850f6cc720fab6a7c0a6862d97c8e8598b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nut-exporter/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-nut-exporter/package.nix b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
index 6edc92ca6ee1..2dab2e916119 100644
--- a/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
@@ -22,6 +22,9 @@ buildGoModule rec {
     mainProgram = "nut_exporter";
     homepage = "https://github.com/DRuggeri/nut_exporter";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jhh ];
+    maintainers = with lib.maintainers; [
+      booxter
+      jhh
+    ];
   };
 }
