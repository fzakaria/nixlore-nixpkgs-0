From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubefwd: 1.25.17 -> 1.25.18
Date: Thu, 29 Oct 2026 05:58:42 +0000
Message-ID: <580392.patch.7131ee2f892f@nixpkgs.nixlore.dev>
In-Reply-To: <580392@nixpkgs.nixlore.dev>
References: <580392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580392/commits/7131ee2f892f588d87d90a5a80f1e53f259c133f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubefwd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubefwd/package.nix b/pkgs/by-name/ku/kubefwd/package.nix
index 47ac88cb186d..596783cc1ddb 100644
--- a/pkgs/by-name/ku/kubefwd/package.nix
+++ b/pkgs/by-name/ku/kubefwd/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubefwd";
-  version = "1.25.17";
+  version = "1.25.18";
 
   src = fetchFromGitHub {
     owner = "txn2";
     repo = "kubefwd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-grdSN28Xm96K/ZoPS+oyeGpte2sV7XHEYUhHlU+gEW4=";
+    hash = "sha256-WP9oBy0+i92FHPkxiR4YzpaZpFRHNYy/HYCpdAwAm8M=";
   };
 
-  vendorHash = "sha256-nHmvzXNKLzqSFB27WFsG/Tlz+LhjXfKdxAdw55A6vUc=";
+  vendorHash = "sha256-aPl1MmAacMtEaEozaiCfGTKvBMYEhMwGniwNfIyNwBY=";
 
   subPackages = [ "cmd/kubefwd" ];
 
