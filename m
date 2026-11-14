From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cecdaemon: 1.0.0-unstable-2025-11-12 -> 1.0.0
Date: Sat, 14 Nov 2026 13:50:36 +0000
Message-ID: <588178.patch.f1b843a8f1e4@nixpkgs.nixlore.dev>
In-Reply-To: <588178@nixpkgs.nixlore.dev>
References: <588178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588178/commits/f1b843a8f1e4ca91b5c852195502d353d494e0df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cecdaemon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cecdaemon/package.nix b/pkgs/by-name/ce/cecdaemon/package.nix
index 2194ff8e7b0c..f64554fd9cef 100644
--- a/pkgs/by-name/ce/cecdaemon/package.nix
+++ b/pkgs/by-name/ce/cecdaemon/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "cecdaemon";
-  version = "1.0.0-unstable-2025-11-12";
+  version = "1.0.0";
   pyproject = true;
   __structuredAttrs = true;
   strictDeps = true;
