From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runc: 1.5.3 -> 1.6.0
Date: Sat, 28 Nov 2026 02:06:17 +0000
Message-ID: <594424.patch.4d2127d0915a@nixpkgs.nixlore.dev>
In-Reply-To: <594424@nixpkgs.nixlore.dev>
References: <594424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594424/commits/4d2127d0915aa661bfeab2e35fee9e2a9c3de4fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
index 36fa6256cb86..2d790da68dca 100644
--- a/pkgs/by-name/ru/runc/package.nix
+++ b/pkgs/by-name/ru/runc/package.nix
@@ -16,7 +16,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "runc";
-  version = "1.5.3";
+  version = "1.6.0";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     owner = "opencontainers";
     repo = "runc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4BbLZtIjX1UXDHTbi5dH9MhtGmGDVTzMztOiIZolrZk=";
+    hash = "sha256-mRmD/reiUOQwe6J5leznUJXS1qEzDvo5uYAgPtHggEQ=";
   };
 
   vendorHash = null;
