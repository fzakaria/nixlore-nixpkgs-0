From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-mongoengine: 1.0.0-unstable-2022-08-16 -> 1.0.0
Date: Fri, 22 Aug 2025 10:53:12 +0000
Message-ID: <435852.patch.7e83319d20de@nixpkgs.nixlore.dev>
In-Reply-To: <435852@nixpkgs.nixlore.dev>
References: <435852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435852/commits/7e83319d20de335a21d751ae937cdec6f36e1c48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-mongoengine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
index 81946417266b..f8c45321163f 100644
--- a/pkgs/development/python-modules/flask-mongoengine/default.nix
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "flask-mongoengine";
-  version = "1.0.0-unstable-2022-08-16";
+  version = "1.0.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
