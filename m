From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlcmd: 1.10.0 -> 1.11.0
Date: Wed, 18 Nov 2026 10:17:40 +0000
Message-ID: <589871.patch.3fada4cc5825@nixpkgs.nixlore.dev>
In-Reply-To: <589871@nixpkgs.nixlore.dev>
References: <589871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589871/commits/3fada4cc58250d6ccf6dde890ffb5ae7429eb22c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlcmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sqlcmd/package.nix b/pkgs/by-name/sq/sqlcmd/package.nix
index 81b4a0930751..69586e764bc0 100644
--- a/pkgs/by-name/sq/sqlcmd/package.nix
+++ b/pkgs/by-name/sq/sqlcmd/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sqlcmd";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     repo = "go-sqlcmd";
     owner = "microsoft";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-FZJiIC8rhZGE0nLY81GUHVXouvhNbx5gj+Xy2z8uxjw=";
+    sha256 = "sha256-Rex3Hr2JKU16fy2HLxNFrMq+RDXZdZ1/9j1pFDlHxFQ=";
   };
 
-  vendorHash = "sha256-y2AuRgi8o2ttGkBI/rUEtMbcoIj/BvpVdSVamDbaCpo=";
+  vendorHash = "sha256-PONBoXFJh752BStvNYvS9/O4IV4oH9i37Jz+dnCXl1A=";
   proxyVendor = true;
 
   ldflags = [
