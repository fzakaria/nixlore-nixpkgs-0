From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-snmp-exporter: 0.30.1 -> 0.31.0
Date: Sun, 25 Oct 2026 19:47:25 +0000
Message-ID: <578959.patch.9ee1e5a490ea@nixpkgs.nixlore.dev>
In-Reply-To: <578959@nixpkgs.nixlore.dev>
References: <578959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578959/commits/9ee1e5a490ea8532d23cf47566603585060bb6bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-snmp-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix b/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
index 42e6f7855d8e..81e931913e1b 100644
--- a/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "snmp_exporter";
-  version = "0.30.1";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "snmp_exporter";
     rev = "v${version}";
-    sha256 = "sha256-vLgqcqjnUvXYlxVyybDvra9YY5Im17L4I3LLf77tR8M=";
+    sha256 = "sha256-vpCBDfG5jzxuNUC6iwLiwnP72jLCVGAWFI9jVYbLNAM=";
   };
 
-  vendorHash = "sha256-3Rjt91Xb0Y5OCkwGQVQLZ6zK0+xVk8XNrGfax6zZJ7o=";
+  vendorHash = "sha256-pt/m/I+cW/JDnfiShYExqcWIb+kBWpxF4c0jAnTVdkY=";
 
   buildInputs = [ net-snmp ];
 
