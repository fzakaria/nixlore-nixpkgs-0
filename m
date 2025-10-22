From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webdataset: 1.0.2 -> 0.3.2
Date: Wed, 22 Oct 2025 06:32:08 +0000
Message-ID: <454456.patch.8f2c07d7b321@nixpkgs.nixlore.dev>
In-Reply-To: <454456@nixpkgs.nixlore.dev>
References: <454456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454456/commits/8f2c07d7b321b719e72e19b5025251fbdb698ef8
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
