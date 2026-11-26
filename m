From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-storage-azcopy: 10.34.0 -> 10.34.2
Date: Thu, 26 Nov 2026 07:46:41 +0000
Message-ID: <593479.patch.1b91e40342ef@nixpkgs.nixlore.dev>
In-Reply-To: <593479@nixpkgs.nixlore.dev>
References: <593479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593479/commits/1b91e40342ef4c12a9daffdc1c436450570a135d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-storage-azcopy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azure-storage-azcopy/package.nix b/pkgs/by-name/az/azure-storage-azcopy/package.nix
index bd9dfb59d7f7..a53d6ea62574 100644
--- a/pkgs/by-name/az/azure-storage-azcopy/package.nix
+++ b/pkgs/by-name/az/azure-storage-azcopy/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "azure-storage-azcopy";
-  version = "10.34.0";
+  version = "10.34.2";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-storage-azcopy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QlG00/cdnO3reST3iNE/x36Sl/z8nI/Vz3Zm9Z5KvWw=";
+    hash = "sha256-2XGMLtUWWWEFgPhpcwXn2guXYxS4UUZAidx/j1yiCb0=";
   };
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-AdE4SP/Phajd2vVsyOmyAjdrTotCxA91xc51g4xEohI=";
+  vendorHash = "sha256-lq2BRjlWJSpCqhUuImuJPxj4/u7H89V8/SyZliYsXAA=";
 
   doCheck = false;
 
