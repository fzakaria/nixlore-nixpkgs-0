From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauno-monitor: 0.3.9 -> .0.3.9
Date: Fri, 06 Nov 2026 05:55:32 +0000
Message-ID: <583879.patch.1774c9738de4@nixpkgs.nixlore.dev>
In-Reply-To: <583879@nixpkgs.nixlore.dev>
References: <583879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583879/commits/1774c9738de497152e52c39bccd19ef69129e814
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauno-monitor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tauno-monitor/package.nix b/pkgs/by-name/ta/tauno-monitor/package.nix
index 4bcf3b71e299..f3ec90daf100 100644
--- a/pkgs/by-name/ta/tauno-monitor/package.nix
+++ b/pkgs/by-name/ta/tauno-monitor/package.nix
@@ -14,7 +14,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tauno-monitor";
-  version = "0.3.9";
+  version = ".0.3.9";
   pyproject = false;
 
   __structuredAttrs = true;
