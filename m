From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mkdocs-material-extensions: use `tag` in place of `rev`, don't re-use `pname`
Date: Tue, 11 Nov 2025 17:10:57 +0000
Message-ID: <460713.patch.2e10bc8d0dee@nixpkgs.nixlore.dev>
In-Reply-To: <460713@nixpkgs.nixlore.dev>
References: <460713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460713/commits/2e10bc8d0dee4ebc94862f72daaade9be7d3c915
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-material/mkdocs-material-extensions.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix b/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
index 0dd9c1d32b61..e519284956d3 100644
--- a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
+++ b/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
@@ -12,8 +12,8 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "facelessuser";
-    repo = pname;
-    rev = "refs/tags/${version}";
+    repo = "mkdocs-material-extensions";
+    tag = version;
     hash = "sha256-/jU30Ol10/4haR3ZPJWZ3iWRfXG/RUOU1oclOYGjjAY=";
   };
 
