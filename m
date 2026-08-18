From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tomlrt: 2.2.1 -> 2.2.3
Date: Tue, 18 Aug 2026 01:31:29 +0000
Message-ID: <553772.patch.6d79b7c12b2e@nixpkgs.nixlore.dev>
In-Reply-To: <553772@nixpkgs.nixlore.dev>
References: <553772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553772/commits/6d79b7c12b2e64bdb7eea2d2843dc7c6ea23d6f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tomlrt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tomlrt/default.nix b/pkgs/development/python-modules/tomlrt/default.nix
index 3a660e3373c9..062fb432978a 100644
--- a/pkgs/development/python-modules/tomlrt/default.nix
+++ b/pkgs/development/python-modules/tomlrt/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tomlrt";
-  version = "2.2.1";
+  version = "2.2.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-CWKHINwKrTP64H3HChRJyjrBW7cU0TS2ouY9++tPVcE=";
+    hash = "sha256-oKs4NDSLP0eFnBMGrigrzafHgOgnBFWkwMLb1LQkwIk=";
   };
 
   build-system = [ hatchling ];
