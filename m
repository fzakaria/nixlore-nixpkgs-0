From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.otcextensions: 0.34.4 -> 0.34.7
Date: Sat, 01 Aug 2026 12:49:59 +0000
Message-ID: <548080.patch.f92166e0c875@nixpkgs.nixlore.dev>
In-Reply-To: <548080@nixpkgs.nixlore.dev>
References: <548080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548080/commits/f92166e0c8752c95be9d7bd5c0bb223f9044c2e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/otcextensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/otcextensions/default.nix b/pkgs/development/python-modules/otcextensions/default.nix
index 10e0aff66a21..d8ef6ce8f48c 100644
--- a/pkgs/development/python-modules/otcextensions/default.nix
+++ b/pkgs/development/python-modules/otcextensions/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "otcextensions";
-  version = "0.34.4";
+  version = "0.34.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opentelekomcloud";
     repo = "python-otcextensions";
     tag = version;
-    hash = "sha256-dXnXKg6EYgSydzTGi+ogibCqNAN94Hib0Czt1wbZJ8o=";
+    hash = "sha256-VOBeSAoHTqKjoWno16+aHOOfbst2wUjtAqz7MvGRT6U=";
   };
 
   env.PBR_VERSION = version;
