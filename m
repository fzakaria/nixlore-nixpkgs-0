From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glom: 24.11.0 -> 25.12.0
Date: Sat, 03 Jan 2026 23:22:29 +0000
Message-ID: <476737.patch.bb6c8f401bb6@nixpkgs.nixlore.dev>
In-Reply-To: <476737@nixpkgs.nixlore.dev>
References: <476737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476737/commits/bb6c8f401bb6dfec31d7bd40f3a40bd21cd8f576
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glom/default.nix b/pkgs/development/python-modules/glom/default.nix
index d85496e28adc..f4879e5cc38c 100644
--- a/pkgs/development/python-modules/glom/default.nix
+++ b/pkgs/development/python-modules/glom/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "glom";
-  version = "24.11.0";
+  version = "25.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QyX5Z1mpEgRK97bGvQ26RK2MHrYDiqsFcylmHSAhuyc=";
+    hash = "sha256-GufaiL42k99ArSe99Xp2WlXAdchslxvN3WeSdAPrAGk=";
   };
 
   build-system = [ setuptools ];
