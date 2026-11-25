From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylamarzocco: 2.5.6 -> 2.6.0
Date: Wed, 25 Nov 2026 12:30:39 +0000
Message-ID: <593032.patch.b412ead97088@nixpkgs.nixlore.dev>
In-Reply-To: <593032@nixpkgs.nixlore.dev>
References: <593032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593032/commits/b412ead9708889ce94662ff8f6aba58cf4e1337a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylamarzocco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index b01d6ef0f745..45f1e7e0ad2b 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylamarzocco";
-  version = "2.5.6";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "pylamarzocco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DidQTryqHainXf7by9oOI8g8sArPdsa6+YhJMbO/4QA=";
+    hash = "sha256-y8IdKWw8R4+aD4PzjSx5ym71/zqL+Q6/g3FL85XgwbU=";
   };
 
   build-system = [ setuptools ];
