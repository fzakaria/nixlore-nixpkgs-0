From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.invisible-watermark: 0.2.0 -> 0.1.5
Date: Fri, 05 Sep 2025 08:50:43 +0000
Message-ID: <440362.patch.005bf1b0cf47@nixpkgs.nixlore.dev>
In-Reply-To: <440362@nixpkgs.nixlore.dev>
References: <440362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440362/commits/005bf1b0cf478e61bb38304474e6b95de28f4318
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/invisible-watermark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/invisible-watermark/default.nix b/pkgs/development/python-modules/invisible-watermark/default.nix
index 00ca42d94b22..8bbcbecb1f1f 100644
--- a/pkgs/development/python-modules/invisible-watermark/default.nix
+++ b/pkgs/development/python-modules/invisible-watermark/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "invisible-watermark";
-  version = "0.2.0";
+  version = "0.1.5";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
