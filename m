From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.midea-local: 6.8.0 -> 6.11.1
Date: Mon, 13 Jul 2026 07:50:53 +0000
Message-ID: <541344.patch.3ffa5c94a047@nixpkgs.nixlore.dev>
In-Reply-To: <541344@nixpkgs.nixlore.dev>
References: <541344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541344/commits/3ffa5c94a04787ca8398997ac55aaa656a72dd9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/midea-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index dfe5c3294d80..8c22333800ab 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "midea-local";
-  version = "6.8.0";
+  version = "6.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
     tag = "v${version}";
-    hash = "sha256-tJxSAjugFWvlpmLE7A7+wqsxM8RlgPQGE0fH7cdwxxI=";
+    hash = "sha256-j5mkvd9C/X51M/CZPOo3pn4uLWtRJSvUICggfoSzqcM=";
   };
 
   build-system = [ setuptools ];
