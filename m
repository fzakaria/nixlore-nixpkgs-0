From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-favicon: 1.0.1 -> 1.1.0
Date: Sat, 14 Feb 2026 13:58:58 +0000
Message-ID: <490393.patch.eb42c1f80dd7@nixpkgs.nixlore.dev>
In-Reply-To: <490393@nixpkgs.nixlore.dev>
References: <490393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490393/commits/eb42c1f80dd7770df727394edb1a3ccc4b693e3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-favicon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-favicon/default.nix b/pkgs/development/python-modules/sphinx-favicon/default.nix
index c006ec3ca9d8..7ab23d9c8e36 100644
--- a/pkgs/development/python-modules/sphinx-favicon/default.nix
+++ b/pkgs/development/python-modules/sphinx-favicon/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "sphinx-favicon";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tcmetzger";
     repo = "sphinx-favicon";
     tag = "v${version}";
-    hash = "sha256-Arcjj+6WWuSfufh8oqrDyAtjp07j1JEuw2YlmFcfL3U=";
+    hash = "sha256-8zKG145BttlE8HYJ0H8O762TYC9KeIO8L9UfgNDs+i8=";
   };
 
   build-system = [
