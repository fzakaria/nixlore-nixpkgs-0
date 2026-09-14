From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hachoir: 3.3.0 -> 3.4.0
Date: Mon, 14 Sep 2026 00:53:45 +0000
Message-ID: <563052.patch.636e19c0bd50@nixpkgs.nixlore.dev>
In-Reply-To: <563052@nixpkgs.nixlore.dev>
References: <563052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563052/commits/636e19c0bd506f9badfc3692976a87b932881b8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hachoir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hachoir/default.nix b/pkgs/development/python-modules/hachoir/default.nix
index 970577de1ac5..63efd74352b0 100644
--- a/pkgs/development/python-modules/hachoir/default.nix
+++ b/pkgs/development/python-modules/hachoir/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "hachoir";
-  version = "3.3.0";
+  version = "3.4.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "vstinner";
     repo = "hachoir";
     tag = version;
-    hash = "sha256-sTUJx8Xyhw4Z6juRtREw/okuVjSTSVWpSLKeZ7T8IR8=";
+    hash = "sha256-K4spxgaGasouOBK5uwcogCFBY7W7a5uR+TkkuH6QISM=";
   };
 
   propagatedBuildInputs = [ urwid ];
