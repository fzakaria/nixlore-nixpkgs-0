From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.class-doc: 0.2.6 -> 1.25
Date: Fri, 29 Aug 2025 10:13:12 +0000
Message-ID: <438207.patch.60984f198fa3@nixpkgs.nixlore.dev>
In-Reply-To: <438207@nixpkgs.nixlore.dev>
References: <438207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438207/commits/60984f198fa39493c4c24546d8643ce29bf2c489
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/class-doc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/class-doc/default.nix b/pkgs/development/python-modules/class-doc/default.nix
index 70ea060fe501..baf2ab70f785 100644
--- a/pkgs/development/python-modules/class-doc/default.nix
+++ b/pkgs/development/python-modules/class-doc/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "class-doc";
-  version = "0.2.6";
+  version = "1.25";
   format = "pyproject";
 
   src = fetchFromGitHub {
