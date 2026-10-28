From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: 1.21.0 -> 1.21.2
Date: Wed, 28 Oct 2026 07:40:55 +0000
Message-ID: <579957.patch.9d74717c3c78@nixpkgs.nixlore.dev>
In-Reply-To: <579957@nixpkgs.nixlore.dev>
References: <579957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579957/commits/9d74717c3c785232c08fdd5a0ab8269fa28160ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-alloy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index d90ec62774ee..23c57b3b91ec 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -17,7 +17,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "grafana-alloy";
-  version = "1.21.0";
+  version = "1.21.2";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "alloy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/RIYG1ScuDm5fz3DcmGo6bgtecnX5upDSJxfI9c/96c=";
+    hash = "sha256-9TUFOcDITpC86/Fe+tbPzIp6Q3D117qVEhb29zkRR8E=";
   };
 
   postUnpack = lib.optionalString withBeyla (
@@ -80,7 +80,7 @@ buildGo127Module (finalAttrs: {
   modRoot = "collector";
 
   proxyVendor = true;
-  vendorHash = "sha256-PmVzCrp7UmUQrPPjoa422SPoHhbDROcGPYbh8inl3wk=";
+  vendorHash = "sha256-PvTmwj4YsOjrvB8JmgT5B+Yt9GuwTpk53hYl3OW+2e0=";
 
   subPackages = [ "." ];
 
