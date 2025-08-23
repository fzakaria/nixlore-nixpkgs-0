From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xlwt: 1.3.0-unstable-2018-09-16 -> 1.3.0
Date: Sat, 23 Aug 2025 10:28:20 +0000
Message-ID: <436156.patch.84ec23ae2efb@nixpkgs.nixlore.dev>
In-Reply-To: <436156@nixpkgs.nixlore.dev>
References: <436156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436156/commits/84ec23ae2efbb0ee4665fd2d64ec49108df94c5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xlwt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xlwt/default.nix b/pkgs/development/python-modules/xlwt/default.nix
index 008566a6b2dd..e4af54853105 100644
--- a/pkgs/development/python-modules/xlwt/default.nix
+++ b/pkgs/development/python-modules/xlwt/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "xlwt";
-  version = "1.3.0-unstable-2018-09-16";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
