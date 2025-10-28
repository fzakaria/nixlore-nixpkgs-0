From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webdataset: 1.0.2 -> 0.3.2
Date: Tue, 28 Oct 2025 08:33:06 +0000
Message-ID: <456400.patch.b4b1afce194d@nixpkgs.nixlore.dev>
In-Reply-To: <456400@nixpkgs.nixlore.dev>
References: <456400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456400/commits/b4b1afce194dcd432b119a0a761ecb6d5893a15a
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
