From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-vandelay: 1.0.15 -> 2.0.0
Date: Thu, 03 Dec 2026 09:05:18 +0000
Message-ID: <597001.patch.d8a97bcd738f@nixpkgs.nixlore.dev>
In-Reply-To: <597001@nixpkgs.nixlore.dev>
References: <597001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597001/commits/d8a97bcd738f5bb16b80edc49ef68680f48b5764
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index 2e9bf65b58fb..f87a094f1f81 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -12,15 +12,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "1.0.15";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dOKnbdMwfJvVCGZWICfaVmMU+VHxVOodm7YDoSN6Kk0=";
+    hash = "sha256-ro5ls5HrQHA6hkHCIQM+1PcMxNjr7Qhpb2nNhk3X9ig=";
   };
-  cargoHash = "sha256-AAbNeKB0Msyud1H/3s6vgPmkDoIM2+t0exvLNYx/AM8=";
+  cargoHash = "sha256-SgJg8dls5qRphFjjk6x8p3c4v6qSkkZp9yRqyvmVKP0=";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
