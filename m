From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pybotvac: 0.0.28 -> 0.0.29
Date: Thu, 09 Apr 2026 09:20:37 +0000
Message-ID: <508258.patch.acb0df8d297e@nixpkgs.nixlore.dev>
In-Reply-To: <508258@nixpkgs.nixlore.dev>
References: <508258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508258/commits/acb0df8d297e98a2f15d6451867bff8d8d29a86f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybotvac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybotvac/default.nix b/pkgs/development/python-modules/pybotvac/default.nix
index 0944e4590685..df375edd86da 100644
--- a/pkgs/development/python-modules/pybotvac/default.nix
+++ b/pkgs/development/python-modules/pybotvac/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pybotvac";
-  version = "0.0.28";
+  version = "0.0.29";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XIGG8HmjI3dSq42co2e05xHIYjIM39qVanMJLDqWFCg=";
+    hash = "sha256-9mapPFzdAAzHJFuFaxiyGh0utznzTSXzRa6AZRj/Oq8=";
   };
 
   build-system = [ setuptools ];
