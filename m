From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-login: 0.7.0dev0-2024-06-18 -> 0.6.3
Date: Mon, 25 Aug 2025 18:19:54 +0000
Message-ID: <436838.patch.6e169dbf4c86@nixpkgs.nixlore.dev>
In-Reply-To: <436838@nixpkgs.nixlore.dev>
References: <436838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436838/commits/6e169dbf4c861f1c7ef785f23c81bd4b3957ce55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-login/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-login/default.nix b/pkgs/development/python-modules/flask-login/default.nix
index 291c89da6b01..b43e10d357b2 100644
--- a/pkgs/development/python-modules/flask-login/default.nix
+++ b/pkgs/development/python-modules/flask-login/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "flask-login";
-  version = "0.7.0dev0-2024-06-18";
+  version = "0.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
