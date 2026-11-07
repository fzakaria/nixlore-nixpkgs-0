From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-pihole-exporter: 1.3.0 -> 1.3.1
Date: Sat, 07 Nov 2026 11:41:52 +0000
Message-ID: <584395.patch.698693b1a48a@nixpkgs.nixlore.dev>
In-Reply-To: <584395@nixpkgs.nixlore.dev>
References: <584395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584395/commits/698693b1a48a4eae7f632ad687895c7c27747674
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pihole-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix b/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
index 79a9198a7081..7b4876d306cf 100644
--- a/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "pihole-exporter";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "eko";
     repo = "pihole-exporter";
     rev = "v${version}";
-    sha256 = "sha256-BCYO84Vf+A4utHh45LkbPleUhHrqp/EVa+8NbVELSBs=";
+    sha256 = "sha256-y/ACJ85gy3HnqZ/KZM4OvjdXv1CeYesJvzGCCZlgpQk=";
   };
 
-  vendorHash = "sha256-ueaKB0n2Q4J0XR/7JVvfUC1zAiDgSXyyDeCymEaERCA=";
+  vendorHash = "sha256-qAcxX4yIyd/fWsJ4CM0QEn+f7JAeY1LgUr3aGE+SAPM=";
 
   meta = {
     description = "Prometheus exporter for PI-Hole's Raspberry PI ad blocker";
