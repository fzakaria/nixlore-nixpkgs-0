From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: 1.21.3 -> 1.22.0
Date: Sat, 21 Nov 2026 07:43:25 +0000
Message-ID: <591195.patch.3c518b9eaa22@nixpkgs.nixlore.dev>
In-Reply-To: <591195@nixpkgs.nixlore.dev>
References: <591195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591195/commits/3c518b9eaa227dbc6e6615df8208f89202e06947
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-alloy/beyla.json  | 8 ++++----
 pkgs/by-name/gr/grafana-alloy/package.nix | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/beyla.json b/pkgs/by-name/gr/grafana-alloy/beyla.json
index b0970c6a7d70..343ab93500e0 100644
--- a/pkgs/by-name/gr/grafana-alloy/beyla.json
+++ b/pkgs/by-name/gr/grafana-alloy/beyla.json
@@ -1,10 +1,10 @@
 {
   "amd64": {
-    "url": "https://github.com/grafana/beyla/releases/download/v3.38.1/beyla-linux-amd64-v3.38.1.tar.gz",
-    "hash": "sha256-1GpzGW4yg+FBgXvCd7fQKRhRoFvG1nrUyazItwVDwZE="
+    "url": "https://github.com/grafana/beyla/releases/download/v3.40.0/beyla-linux-amd64-v3.40.0.tar.gz",
+    "hash": "sha256-6VC+yBHPRtu2fJnwLnueTBWDOxPAMHNv2gPvzbCr5lw="
   },
   "arm64": {
-    "url": "https://github.com/grafana/beyla/releases/download/v3.38.1/beyla-linux-arm64-v3.38.1.tar.gz",
-    "hash": "sha256-tHr1oh1TC6p8zzLEZGKL/WfzHRht2beZXpXMtmhw1XM="
+    "url": "https://github.com/grafana/beyla/releases/download/v3.40.0/beyla-linux-arm64-v3.40.0.tar.gz",
+    "hash": "sha256-WqdLHPU26t8hPpf6e7GZPM5FgZUIPlrc3NJn+VDy65o="
   }
 }
diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 061571285aa4..c47eaf51602f 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -17,7 +17,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "grafana-alloy";
-  version = "1.21.3";
+  version = "1.22.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "alloy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JBGa4lCRbBHCYs8KCEobShKLOl6AN2mvceS/TlsFzRI=";
+    hash = "sha256-Zo/eZHvo5achk1/Li/1SnFGmbggU+sklV09tsAfBalg=";
   };
 
   postUnpack = lib.optionalString withBeyla (
@@ -48,7 +48,7 @@ buildGo127Module (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/internal/web/ui";
-    hash = "sha256-rUXEnlgIr+YuQI1abqoUmJMFoYpl41snjbhXVeZNCaU=";
+    hash = "sha256-s5vbrl83slJ1yTGK3ICQUirZ5nJ1XhX8Ki6DaeahJQM=";
   };
 
   frontend = buildNpmPackage {
@@ -80,7 +80,7 @@ buildGo127Module (finalAttrs: {
   modRoot = "collector";
 
   proxyVendor = true;
-  vendorHash = "sha256-DIW976Sd81ODWvvDRkZhiLFNgPeFjUX4HoNDBQOAvHA=";
+  vendorHash = "sha256-CBLfxNm85Ah6gXHBtgk5tgEozd0fAUjUClv9Ic2AvtM=";
 
   subPackages = [ "." ];
 
