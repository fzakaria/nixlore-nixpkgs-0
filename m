From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-ping-exporter: 1.3.0 -> 1.3.1
Date: Thu, 22 Oct 2026 08:54:30 +0000
Message-ID: <577249.patch.07f921088865@nixpkgs.nixlore.dev>
In-Reply-To: <577249@nixpkgs.nixlore.dev>
References: <577249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577249/commits/07f921088865b5aac3e6e47363bc4a2f2efb4fe3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-ping-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-ping-exporter/package.nix b/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
index d342b7d2586c..043f4fb64230 100644
--- a/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ping-exporter";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "czerwonk";
     repo = "ping_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-faMYFo6QdiyLZ5v7BcsIakQ0SD4r6Jb2VQvGuWzjrmI=";
+    hash = "sha256-/fjegXtPh1PuQZtCItYXY2/yUxSWfmfFZyO/pL5GxjU=";
   };
 
-  vendorHash = "sha256-xO+86cajEkPj2+6DtShbPjspDmpb1egm76ok/2V0NMM=";
+  vendorHash = "sha256-i6iYQ0X35y5eIunVJChP55U3V21b8f5atqRB/8HTXC0=";
 
   meta = {
     description = "Prometheus exporter for ICMP echo requests";
