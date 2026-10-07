From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-blackbox-exporter: 0.28.0 -> 0.29.0
Date: Wed, 07 Oct 2026 13:29:53 +0000
Message-ID: <571318.patch.b8235e24efbb@nixpkgs.nixlore.dev>
In-Reply-To: <571318@nixpkgs.nixlore.dev>
References: <571318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571318/commits/b8235e24efbb0b9011268f8516793cc43231c341
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
index 5761984cbf0c..4856deb44b3e 100644
--- a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule rec {
   pname = "blackbox_exporter";
-  version = "0.28.0";
+  version = "0.29.0";
   rev = "v${version}";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "prometheus";
     repo = "blackbox_exporter";
-    sha256 = "sha256-Wt4AVBDptGJ4BlPzdaym5YyXRo0ApBDGEhoSrX7oRf4=";
+    sha256 = "sha256-5F7jzFzQWQH6xhrjG2wwQ4QB0/vXl96RddrTaYIsaZg=";
   };
 
-  vendorHash = "sha256-WhXKBG1eCbXFQZmLwKsxjVV6uAfCMEIqco8Jr+vNdPI=";
+  vendorHash = "sha256-4K4TXylVNk1d/E+jhAU+dm2GbF4Xl9h3nrFtTRf+siY=";
 
   # dns-lookup is performed for the tests
   doCheck = false;
