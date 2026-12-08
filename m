From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-box: 8.0.1 -> 8.1.0
Date: Tue, 08 Dec 2026 07:17:25 +0000
Message-ID: <599096.patch.c86713854e8e@nixpkgs.nixlore.dev>
In-Reply-To: <599096@nixpkgs.nixlore.dev>
References: <599096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599096/commits/c86713854e8ef93afc140a3ab47631fdebe3e1c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-box/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
index 6ed3239e8518..6f10c0c46cd9 100644
--- a/pkgs/development/python-modules/python-box/default.nix
+++ b/pkgs/development/python-modules/python-box/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-box";
-  version = "8.0.1";
+  version = "8.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cdgriffith";
     repo = "Box";
     tag = finalAttrs.version;
-    hash = "sha256-7/yr4nQHd2SqH8tNoOWbss0weDNPYk5b1XkqjdskDYQ=";
+    hash = "sha256-MQB1dM1pVTcchwEtaNo4acGRQN8P1y5ZLa5hvWPcZ1Q=";
   };
 
   build-system = [
