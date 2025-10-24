From: "Felix Breidenstein" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-storagebox-exporter: Fix typo and add me as maintainer
Date: Fri, 24 Oct 2025 12:11:12 +0000
Message-ID: <455218.patch.c6f8d6bf54ed@nixpkgs.nixlore.dev>
In-Reply-To: <455218@nixpkgs.nixlore.dev>
References: <455218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455218/commits/c6f8d6bf54ed5831e1526d66da145b3dd04f1837
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix b/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix
index f9b5b50b1696..f27b93433e8c 100644
--- a/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix
@@ -19,11 +19,12 @@ buildGoModule rec {
 
   meta = {
     description = "Prometheus exporter for Hetzner storage boxes";
-    homepage = "https://github.com/fleaz/prometheus-storage-exporter";
+    homepage = "https://github.com/fleaz/prometheus-storagebox-exporter";
     license = lib.licenses.mit;
     mainProgram = "prometheus-storagebox-exporter";
     maintainers = with lib.maintainers; [
       erethon
+      fleaz
     ];
   };
 }
