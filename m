From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: 1.21.2 -> 1.21.3
Date: Mon, 09 Nov 2026 07:26:30 +0000
Message-ID: <585292.patch.b9db14c5b057@nixpkgs.nixlore.dev>
In-Reply-To: <585292@nixpkgs.nixlore.dev>
References: <585292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585292/commits/b9db14c5b057e0aebd58046395caedf1e43e9498
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-alloy/beyla.json  | 8 ++++----
 pkgs/by-name/gr/grafana-alloy/package.nix | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/beyla.json b/pkgs/by-name/gr/grafana-alloy/beyla.json
index 3a8a1cbb7734..b0970c6a7d70 100644
--- a/pkgs/by-name/gr/grafana-alloy/beyla.json
+++ b/pkgs/by-name/gr/grafana-alloy/beyla.json
@@ -1,10 +1,10 @@
 {
   "amd64": {
-    "url": "https://github.com/grafana/beyla/releases/download/v3.38.0/beyla-linux-amd64-v3.38.0.tar.gz",
-    "hash": "sha256-fXYKankF3Pyf0EaJZLGf4XKPCoPdVBFSQ+c0bI+vN7w="
+    "url": "https://github.com/grafana/beyla/releases/download/v3.38.1/beyla-linux-amd64-v3.38.1.tar.gz",
+    "hash": "sha256-1GpzGW4yg+FBgXvCd7fQKRhRoFvG1nrUyazItwVDwZE="
   },
   "arm64": {
-    "url": "https://github.com/grafana/beyla/releases/download/v3.38.0/beyla-linux-arm64-v3.38.0.tar.gz",
-    "hash": "sha256-pvxuhALS3T33AnEZgTVSkBdYSNa/W0NxoGxCXYv+lYY="
+    "url": "https://github.com/grafana/beyla/releases/download/v3.38.1/beyla-linux-arm64-v3.38.1.tar.gz",
+    "hash": "sha256-tHr1oh1TC6p8zzLEZGKL/WfzHRht2beZXpXMtmhw1XM="
   }
 }
diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 23c57b3b91ec..061571285aa4 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -17,7 +17,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "grafana-alloy";
-  version = "1.21.2";
+  version = "1.21.3";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "alloy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9TUFOcDITpC86/Fe+tbPzIp6Q3D117qVEhb29zkRR8E=";
+    hash = "sha256-JBGa4lCRbBHCYs8KCEobShKLOl6AN2mvceS/TlsFzRI=";
   };
 
   postUnpack = lib.optionalString withBeyla (
@@ -80,7 +80,7 @@ buildGo127Module (finalAttrs: {
   modRoot = "collector";
 
   proxyVendor = true;
-  vendorHash = "sha256-PvTmwj4YsOjrvB8JmgT5B+Yt9GuwTpk53hYl3OW+2e0=";
+  vendorHash = "sha256-DIW976Sd81ODWvvDRkZhiLFNgPeFjUX4HoNDBQOAvHA=";
 
   subPackages = [ "." ];
 
