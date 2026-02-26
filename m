From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-cid: 0.4.0 -> 0.5.0
Date: Thu, 26 Feb 2026 19:54:47 +0000
Message-ID: <494470.patch.92a967c209dc@nixpkgs.nixlore.dev>
In-Reply-To: <494470@nixpkgs.nixlore.dev>
References: <494470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494470/commits/92a967c209dc6e2fce8634d726c25a8e30cf2a70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-cid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-cid/default.nix b/pkgs/development/python-modules/py-cid/default.nix
index f60f46f4c2f6..5bec95829c63 100644
--- a/pkgs/development/python-modules/py-cid/default.nix
+++ b/pkgs/development/python-modules/py-cid/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "py-cid";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ipld";
     repo = "py-cid";
     tag = "v${version}";
-    hash = "sha256-IYjk7sajHFWgsOMxwk1tWvKtTfPN8vHoNeENQed7MiU=";
+    hash = "sha256-ufApwZW+MJHPiiEG/E221KTlOqwNN8icb9fcn/cX1AQ=";
   };
 
   pythonRelaxDeps = [ "base58" ];
