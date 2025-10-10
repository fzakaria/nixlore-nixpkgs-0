From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webio-api: 0.1.11 -> 0.1.12
Date: Fri, 10 Oct 2025 06:00:18 +0000
Message-ID: <450568.patch.c76ce7c5cf66@nixpkgs.nixlore.dev>
In-Reply-To: <450568@nixpkgs.nixlore.dev>
References: <450568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450568/commits/c76ce7c5cf66fe511240a4bd35c93fa749193df4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webio-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webio-api/default.nix b/pkgs/development/python-modules/webio-api/default.nix
index b77a2460b0b0..f06c0f6a2403 100644
--- a/pkgs/development/python-modules/webio-api/default.nix
+++ b/pkgs/development/python-modules/webio-api/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "webio-api";
-  version = "0.1.11";
+  version = "0.1.12";
   pyproject = true;
 
   src = fetchPypi {
     pname = "webio_api";
     inherit version;
-    hash = "sha256-fPlAWu/P9gOjlQ62qAesLcLkNznAiMAAqxAlQi9oxZk=";
+    hash = "sha256-xS1uf407+ommERkZSYrElD6/tNXyBma3OFs4jUE5+tY=";
   };
 
   build-system = [ setuptools ];
