From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devtoolbox: 1.3.0 -> 1.3.1
Date: Thu, 02 Apr 2026 16:38:42 +0000
Message-ID: <506057.patch.ddfd021acb10@nixpkgs.nixlore.dev>
In-Reply-To: <506057@nixpkgs.nixlore.dev>
References: <506057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506057/commits/ddfd021acb10215492684a6e0e0be60077cb61d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devtoolbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devtoolbox/package.nix b/pkgs/by-name/de/devtoolbox/package.nix
index 3cad1a4f6cc7..fe7a8e88472a 100644
--- a/pkgs/by-name/de/devtoolbox/package.nix
+++ b/pkgs/by-name/de/devtoolbox/package.nix
@@ -20,14 +20,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "devtoolbox";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = false; # uses meson
 
   src = fetchFromGitHub {
     owner = "aleiepure";
     repo = "devtoolbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ReF70pNMrMweEB4WAGQT++9TxTN4gV1olln7Y6YWCis=";
+    hash = "sha256-BMHUSK32EWy3ooCs1oy2vziDH4B9cbc097nsHq+pftU=";
   };
 
   # test after update
