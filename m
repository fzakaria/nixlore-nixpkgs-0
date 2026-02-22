From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doitlive: 5.2.0 -> 5.2.1
Date: Sun, 22 Feb 2026 05:41:30 +0000
Message-ID: <492946.patch.2104ac61ecaa@nixpkgs.nixlore.dev>
In-Reply-To: <492946@nixpkgs.nixlore.dev>
References: <492946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492946/commits/2104ac61ecaa1e4bf7fd8c3371563d3ff9d88e00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doitlive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
index 1bc8ffd20a26..cb2327b2391e 100644
--- a/pkgs/by-name/do/doitlive/package.nix
+++ b/pkgs/by-name/do/doitlive/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "doitlive";
-  version = "5.2.0";
+  version = "5.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-BBu98ZfDaypJfE0KadrFOnd6d1ZLV6wC1Hd9YFjRcPo=";
+    hash = "sha256-dYelfAT6dHGOdstGIvme9rdi8chh0MHC+EOra+xT0GM=";
   };
 
   build-system = with python3Packages; [ flit-core ];
