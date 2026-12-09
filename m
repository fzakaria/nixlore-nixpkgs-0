From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyglossary: 5.5.0 -> 5.6.0
Date: Wed, 09 Dec 2026 14:00:25 +0000
Message-ID: <599844.patch.0e7ba96a8e41@nixpkgs.nixlore.dev>
In-Reply-To: <599844@nixpkgs.nixlore.dev>
References: <599844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599844/commits/0e7ba96a8e41bc344c24f93487a56e9b1f399af7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyglossary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyglossary/default.nix b/pkgs/development/python-modules/pyglossary/default.nix
index aa2ce97f57df..195f1fe0bc3c 100644
--- a/pkgs/development/python-modules/pyglossary/default.nix
+++ b/pkgs/development/python-modules/pyglossary/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyglossary";
-  version = "5.5.0";
+  version = "5.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ilius";
     repo = "pyglossary";
     tag = finalAttrs.version;
-    hash = "sha256-1paJ3P83vNvUALi+3HMF4O11RaNc8o33uFjKPJMYYuw=";
+    hash = "sha256-s8UU9zcbcZCgaHN0tn6PU38TMYs2oa4ao9VK1zv4348=";
   };
 
   build-system = [
