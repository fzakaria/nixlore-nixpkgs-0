From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-pihole-exporter: 1.2.0 -> 1.3.0
Date: Mon, 26 Oct 2026 23:10:25 +0000
Message-ID: <579430.patch.9c8e9e3ea6c0@nixpkgs.nixlore.dev>
In-Reply-To: <579430@nixpkgs.nixlore.dev>
References: <579430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579430/commits/9c8e9e3ea6c0df180cf0b122c6435b5f005b9fd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pihole-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix b/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
index 9917a79c9511..79a9198a7081 100644
--- a/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "pihole-exporter";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "eko";
     repo = "pihole-exporter";
     rev = "v${version}";
-    sha256 = "sha256-ge4+sWQkJ2Zc7Y7+IYAq6OK6pYkaE3jjFo1rhTaDMu4=";
+    sha256 = "sha256-BCYO84Vf+A4utHh45LkbPleUhHrqp/EVa+8NbVELSBs=";
   };
 
-  vendorHash = "sha256-4qbfXRXEViR/2fCmanlU88zvbJb5oppHWC7rVQaneLc=";
+  vendorHash = "sha256-ueaKB0n2Q4J0XR/7JVvfUC1zAiDgSXyyDeCymEaERCA=";
 
   meta = {
     description = "Prometheus exporter for PI-Hole's Raspberry PI ad blocker";
