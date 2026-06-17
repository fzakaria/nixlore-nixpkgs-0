From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.vncdotool: use __structuredAttrs
Date: Wed, 17 Jun 2026 20:52:36 +0000
Message-ID: <532778.patch.61ac5736f427@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/61ac5736f427642244c265c76857eb450a4db982
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vncdotool/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/vncdotool/default.nix b/pkgs/development/python-modules/vncdotool/default.nix
index bd748fc8156d..5bfb05292676 100644
--- a/pkgs/development/python-modules/vncdotool/default.nix
+++ b/pkgs/development/python-modules/vncdotool/default.nix
@@ -15,6 +15,7 @@ buildPythonPackage rec {
   pname = "vncdotool";
   version = "1.2.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "sibson";
