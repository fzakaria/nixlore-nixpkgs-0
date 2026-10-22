From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-atlas-exporter: 1.1.0 -> 1.1.1
Date: Thu, 22 Oct 2026 08:54:19 +0000
Message-ID: <577248.patch.a54a179c69d8@nixpkgs.nixlore.dev>
In-Reply-To: <577248@nixpkgs.nixlore.dev>
References: <577248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577248/commits/a54a179c69d816d4ddeac62d99d58b8dd80d29c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-atlas-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix b/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
index d134c128293e..631600b3ebbf 100644
--- a/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "atlas-exporter";
-  version = "1.1.0";
+  version = "1.1.1";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "czerwonk";
     repo = "atlas_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6H/C/prFNfPmZD9C+kLrok/AOVgiWaY3DdjdqktHQmQ=";
+    hash = "sha256-l7weH1in1JMgiQ8qtCylse3NrO1hrvWVdEzPzLcTsso=";
   };
 
-  vendorHash = "sha256-zHLeH2ExPpvOzAfm1llAPtac49AbYmnuTdYMTUNMb1Q=";
+  vendorHash = "sha256-UeXcNY82JoBmJSb8DXEFNlDv09dyD4R/nzxslosfuP0=";
 
   meta = {
     description = "Prometheus exporter for RIPE Atlas measurement results";
