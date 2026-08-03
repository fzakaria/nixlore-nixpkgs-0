From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.textualeffects: set __structuredAttrs
Date: Mon, 03 Aug 2026 11:02:52 +0000
Message-ID: <548770.patch.669b7186ea6c@nixpkgs.nixlore.dev>
In-Reply-To: <548770@nixpkgs.nixlore.dev>
References: <548770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548770/commits/669b7186ea6c42806e1df2c4739992780aab875e
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textualeffects/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/textualeffects/default.nix b/pkgs/development/python-modules/textualeffects/default.nix
index 7ab028192222..2ac9109581f4 100644
--- a/pkgs/development/python-modules/textualeffects/default.nix
+++ b/pkgs/development/python-modules/textualeffects/default.nix
@@ -10,6 +10,7 @@ buildPythonPackage rec {
   pname = "textualeffects";
   version = "0.2.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
