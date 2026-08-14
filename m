From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dep-logic: 0.6.0 -> 0.7.2
Date: Fri, 14 Aug 2026 22:29:48 +0000
Message-ID: <552813.patch.84a6433c1f0b@nixpkgs.nixlore.dev>
In-Reply-To: <552813@nixpkgs.nixlore.dev>
References: <552813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552813/commits/84a6433c1f0baeea9b540e380c6f86b805e7d66f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dep-logic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dep-logic/default.nix b/pkgs/development/python-modules/dep-logic/default.nix
index 3b2b2a377ec0..e272953c41c7 100644
--- a/pkgs/development/python-modules/dep-logic/default.nix
+++ b/pkgs/development/python-modules/dep-logic/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dep-logic";
-  version = "0.6.0";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdm-project";
     repo = "dep-logic";
     tag = finalAttrs.version;
-    hash = "sha256-FfnRpWKsObt38b/2e3t4wgxCtEs6OiEAQfJqhD+hI7c=";
+    hash = "sha256-PozbYtR3glvmYYQUbLiwD9humrt9+Cbc6Yv58qOs+2s=";
   };
 
   nativeBuildInputs = [ pdm-backend ];
