From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pickleshare: enable __structuredAttrs
Date: Sun, 07 Jun 2026 21:50:33 +0000
Message-ID: <529269.patch.b41d471e22cc@nixpkgs.nixlore.dev>
In-Reply-To: <529269@nixpkgs.nixlore.dev>
References: <529269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529269/commits/b41d471e22cc053bd4d6ed31478341d45485de6d
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pickleshare/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pickleshare/default.nix b/pkgs/development/python-modules/pickleshare/default.nix
index 5c732b038fb6..a22dfd8955fd 100644
--- a/pkgs/development/python-modules/pickleshare/default.nix
+++ b/pkgs/development/python-modules/pickleshare/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage (finalAttrs: {
   format = "setuptools";
   pname = "pickleshare";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-h2g9R5ZcHaZc2srzHIRB0SuARM3smspQDNePwsaDr8o=";
