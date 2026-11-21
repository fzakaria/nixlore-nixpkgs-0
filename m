From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-regex: 2026.11.7.20261108 -> 2026.11.19.20261119
Date: Sat, 21 Nov 2026 03:02:01 +0000
Message-ID: <591134.patch.74ad6facfd11@nixpkgs.nixlore.dev>
In-Reply-To: <591134@nixpkgs.nixlore.dev>
References: <591134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591134/commits/74ad6facfd11176d07fc70dc5226d408e2074519
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index 6a83adede1d2..ba4a0af1e5b4 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-regex";
-  version = "2026.11.7.20261108";
+  version = "2026.11.19.20261119";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
     inherit (finalAttrs) version;
-    hash = "sha256-Zg4C4mj11LYc/rIyGnvKE5aLRvUCUH8CGruFyIeyf6k=";
+    hash = "sha256-4m2sv5+cpGKB7MzIWrQpR81seQDZCSQ1ly6As3yFEdM=";
   };
 
   build-system = [ setuptools ];
