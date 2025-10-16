From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webdataset: 1.0.2 -> 0.3.2
Date: Thu, 16 Oct 2025 10:06:16 +0000
Message-ID: <452537.patch.89634509a63e@nixpkgs.nixlore.dev>
In-Reply-To: <452537@nixpkgs.nixlore.dev>
References: <452537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452537/commits/89634509a63ed3ea0e105144691a3e684ebd0227
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webdataset/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/webdataset/default.nix b/pkgs/development/python-modules/webdataset/default.nix
index 7ffca832322f..4cfc5a208e1a 100644
--- a/pkgs/development/python-modules/webdataset/default.nix
+++ b/pkgs/development/python-modules/webdataset/default.nix
@@ -22,7 +22,7 @@
 }:
 buildPythonPackage rec {
   pname = "webdataset";
-  version = "1.0.2";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
