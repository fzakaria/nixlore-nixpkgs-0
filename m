From: "Dylan" <me@dylanmassey.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.click update
Date: Sun, 16 Nov 2025 10:52:26 +0000
Message-ID: <462185.patch.fba0fda5e237@nixpkgs.nixlore.dev>
In-Reply-To: <462185@nixpkgs.nixlore.dev>
References: <462185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462185/commits/fba0fda5e2378a860df1c73ff2c71b59a642584f
X-GitHub-Login: mystreamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index e028343fbb65..47f53fb6580b 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "click";
-  version = "8.2.1";
+  version = "8.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets";
     repo = "click";
     tag = version;
-    hash = "sha256-3FfLKwpfkiGfY2+H2fQoZwLBqfPlV46xw2Bc4YEsyps=";
+    hash = "sha256-MbaIQJr6GbM8JwdbUkbeC8TqWN5dH82pFOqHwJE2PBA=";
   };
 
   build-system = [ flit-core ];
