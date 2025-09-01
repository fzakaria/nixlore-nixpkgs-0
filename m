From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qreactor: 2018-09-29 -> 0.6.1
Date: Mon, 01 Sep 2025 07:15:06 +0000
Message-ID: <439093.patch.a72ff923f78d@nixpkgs.nixlore.dev>
In-Reply-To: <439093@nixpkgs.nixlore.dev>
References: <439093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439093/commits/a72ff923f78da67df20a612b00f98712e6b46ada
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qreactor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
index cd644587e33e..edb9b90a941d 100644
--- a/pkgs/development/python-modules/qreactor/default.nix
+++ b/pkgs/development/python-modules/qreactor/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "qreactor-unstable";
-  version = "2018-09-29";
+  version = "0.6.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
