From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.homevolt: 0.5.0 -> 0.7.0
Date: Mon, 07 Sep 2026 07:49:14 +0000
Message-ID: <560794.patch.7f5ee656c2d2@nixpkgs.nixlore.dev>
In-Reply-To: <560794@nixpkgs.nixlore.dev>
References: <560794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560794/commits/7f5ee656c2d2abc89e61429b53bb459b5bb29bd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homevolt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homevolt/default.nix b/pkgs/development/python-modules/homevolt/default.nix
index ca108dc42400..f11a3412fd49 100644
--- a/pkgs/development/python-modules/homevolt/default.nix
+++ b/pkgs/development/python-modules/homevolt/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "homevolt";
-  version = "0.5.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyHomevolt";
     tag = finalAttrs.version;
-    hash = "sha256-Z+3JwACbdFVivWbhlxO73m1rjyGS+Vc/Y3QICqEY9O0=";
+    hash = "sha256-70as5Hi5/AR5o43/oRVIlW1f8P2pW6KpMSOlfGdWpfw=";
   };
 
   build-system = [ setuptools ];
