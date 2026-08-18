From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smmap: 6.0.0 -> 5.0.3
Date: Tue, 18 Aug 2026 11:09:42 +0000
Message-ID: <553879.patch.e9b237a50342@nixpkgs.nixlore.dev>
In-Reply-To: <553879@nixpkgs.nixlore.dev>
References: <553879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553879/commits/e9b237a50342589b5977481e38c8b6390542f8a6
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream development is continued on 5.x branch with latest release
5.0.3 in 2026 while the 6.0.0 was released in 2023.
The 6.0.0 is marked as yanked on PyPi and replaced by non-breaking 5.0.1

https://pypi.org/project/smmap/#history
https://pypi.org/project/smmap/6.0.0/
---
 pkgs/development/python-modules/smmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smmap/default.nix b/pkgs/development/python-modules/smmap/default.nix
index 27ae1788145f..a9d20b2e2bbc 100644
--- a/pkgs/development/python-modules/smmap/default.nix
+++ b/pkgs/development/python-modules/smmap/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "smmap";
-  version = "6.0.0";
+  version = "5.0.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jXkCjqbMEx2l6rCZpdlamY1DxneZVv/+O0VQQJEQdto=";
+    hash = "sha256-TZ3ruLmQB65HFlq8CGcL10y3S1In3af2Q+zMTp61ZCw=";
   };
 
   build-system = [ setuptools ];
