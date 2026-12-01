From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-regex: 2026.11.19.20261119 -> 2026.11.25.20261127
Date: Tue, 01 Dec 2026 09:46:19 +0000
Message-ID: <596035.patch.8dd4c841d052@nixpkgs.nixlore.dev>
In-Reply-To: <596035@nixpkgs.nixlore.dev>
References: <596035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596035/commits/8dd4c841d052521f127b9fa59b2eb9f88f00be85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index ba4a0af1e5b4..7ca241c804a1 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-regex";
-  version = "2026.11.19.20261119";
+  version = "2026.11.25.20261127";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
     inherit (finalAttrs) version;
-    hash = "sha256-4m2sv5+cpGKB7MzIWrQpR81seQDZCSQ1ly6As3yFEdM=";
+    hash = "sha256-069kqqsJ4NuWUcjloGaT7is57jySuhiPC/Hqn60ftjY=";
   };
 
   build-system = [ setuptools ];
