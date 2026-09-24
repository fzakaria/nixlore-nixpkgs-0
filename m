From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-ping-exporter: 1.2.3 -> 1.3.0
Date: Thu, 24 Sep 2026 13:52:09 +0000
Message-ID: <566518.patch.eb0bd7c9968b@nixpkgs.nixlore.dev>
In-Reply-To: <566518@nixpkgs.nixlore.dev>
References: <566518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566518/commits/eb0bd7c9968b567a703cb4c1607ca3df660fb64d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-ping-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-ping-exporter/package.nix b/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
index 7def7f7449a7..d342b7d2586c 100644
--- a/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ping-exporter";
-  version = "1.2.3";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "czerwonk";
     repo = "ping_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r9+cx5mU3aW9Yf7LoRm1G8izFt3D4gMOlLGuNo4L5z0=";
+    hash = "sha256-faMYFo6QdiyLZ5v7BcsIakQ0SD4r6Jb2VQvGuWzjrmI=";
   };
 
-  vendorHash = "sha256-JKkvg09rtnc4CCUoZ5+NZEVcHh5nLFvkhaBQS4IksF4=";
+  vendorHash = "sha256-xO+86cajEkPj2+6DtShbPjspDmpb1egm76ok/2V0NMM=";
 
   meta = {
     description = "Prometheus exporter for ICMP echo requests";
