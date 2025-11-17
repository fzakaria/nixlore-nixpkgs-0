From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iocsearcher: 2.4.8 -> 2.7.1
Date: Mon, 17 Nov 2025 04:18:12 +0000
Message-ID: <462463.patch.6bdf1f3866ab@nixpkgs.nixlore.dev>
In-Reply-To: <462463@nixpkgs.nixlore.dev>
References: <462463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462463/commits/6bdf1f3866abb85def76726f0fd3161a17362d18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iocsearcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iocsearcher/default.nix b/pkgs/development/python-modules/iocsearcher/default.nix
index b6cffd906c58..d9b24d642f6c 100644
--- a/pkgs/development/python-modules/iocsearcher/default.nix
+++ b/pkgs/development/python-modules/iocsearcher/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "iocsearcher";
-  version = "2.4.8";
+  version = "2.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
