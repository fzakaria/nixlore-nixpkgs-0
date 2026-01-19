From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynina: 0.3.6 -> 1.0.2
Date: Mon, 19 Jan 2026 05:36:49 +0000
Message-ID: <481537.patch.049ca92d74fc@nixpkgs.nixlore.dev>
In-Reply-To: <481537@nixpkgs.nixlore.dev>
References: <481537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481537/commits/049ca92d74fc85b70ee826902f5c781093cc1524
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynina/default.nix b/pkgs/development/python-modules/pynina/default.nix
index 9fa9a3ac46d2..c252e94677bf 100644
--- a/pkgs/development/python-modules/pynina/default.nix
+++ b/pkgs/development/python-modules/pynina/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pynina";
-  version = "0.3.6";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-w5iJXmOd0fqWIZnVG6zDop1t2h4B+4v0/EuwgS00LkA=";
+    hash = "sha256-ypbfvhXKu4pKr/DrWFnAhwMoqShJzWLqlA7/YQzJ9r4=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
