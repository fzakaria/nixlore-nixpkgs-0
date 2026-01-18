From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.plantuml: drop myself as maintainer
Date: Sun, 18 Jan 2026 14:08:54 +0000
Message-ID: <481320.patch.619f71f92220@nixpkgs.nixlore.dev>
In-Reply-To: <481320@nixpkgs.nixlore.dev>
References: <481320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481320/commits/619f71f92220652edf88b5fc7072a6021b19176b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plantuml/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/plantuml/default.nix b/pkgs/development/python-modules/plantuml/default.nix
index 29d89e69935e..e2c46cf32417 100644
--- a/pkgs/development/python-modules/plantuml/default.nix
+++ b/pkgs/development/python-modules/plantuml/default.nix
@@ -33,6 +33,5 @@ buildPythonPackage {
     description = "Python interface to a plantuml web service instead of having to run java locally";
     homepage = "https://github.com/dougn/python-plantuml";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ nikstur ];
   };
 }
