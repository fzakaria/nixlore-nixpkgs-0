From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-ping-exporter: 1.3.1 -> 1.3.2
Date: Tue, 24 Nov 2026 20:49:05 +0000
Message-ID: <592701.patch.430d353e39c8@nixpkgs.nixlore.dev>
In-Reply-To: <592701@nixpkgs.nixlore.dev>
References: <592701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592701/commits/430d353e39c8dff75f2c34f53d45fe08f4921ff1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-ping-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-ping-exporter/package.nix b/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
index 043f4fb64230..5f0d876e91d2 100644
--- a/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ping-exporter";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "czerwonk";
     repo = "ping_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/fjegXtPh1PuQZtCItYXY2/yUxSWfmfFZyO/pL5GxjU=";
+    hash = "sha256-fBUF8QLg792H4PUXDTUAYjSQiXq/tdq/CDcDbi9Pd7A=";
   };
 
-  vendorHash = "sha256-i6iYQ0X35y5eIunVJChP55U3V21b8f5atqRB/8HTXC0=";
+  vendorHash = "sha256-UV0X73UhLFST7/q+qm7p5Iv1gsGi401GfwBKDfDQR1c=";
 
   meta = {
     description = "Prometheus exporter for ICMP echo requests";
