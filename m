From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.logboth: 0.2.0 -> 0.3.0
Date: Mon, 16 Mar 2026 10:58:18 +0000
Message-ID: <500371.patch.76a1eca99253@nixpkgs.nixlore.dev>
In-Reply-To: <500371@nixpkgs.nixlore.dev>
References: <500371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500371/commits/76a1eca99253f707f891eb3e158ba1318993b564
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logboth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/logboth/default.nix b/pkgs/development/python-modules/logboth/default.nix
index 3bb9a7552a16..dcb60fb8f4be 100644
--- a/pkgs/development/python-modules/logboth/default.nix
+++ b/pkgs/development/python-modules/logboth/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "logboth";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "zehkira";
     repo = "logboth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R4FrZK8yxCZ5BFBFp/Fj/WyWa6+rIM6GHl3HZGgp5TI=";
+    hash = "sha256-sPt0Xdh2i71riP3L2knXvL25Q08vtnhfzGnDrKqdXtQ=";
   };
 
   build-system = [ setuptools ];
