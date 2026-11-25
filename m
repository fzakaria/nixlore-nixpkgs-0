From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bsdiff4: 1.4.2 -> 1.4.4
Date: Wed, 25 Nov 2026 14:47:33 +0000
Message-ID: <593110.patch.83f5ebaa66d8@nixpkgs.nixlore.dev>
In-Reply-To: <593110@nixpkgs.nixlore.dev>
References: <593110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593110/commits/83f5ebaa66d8f720ff53bb2a68da9bac3d3b8941
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsdiff4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bsdiff4/default.nix b/pkgs/development/python-modules/bsdiff4/default.nix
index f93e67f0d61e..632d04acb6ea 100644
--- a/pkgs/development/python-modules/bsdiff4/default.nix
+++ b/pkgs/development/python-modules/bsdiff4/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bsdiff4";
-  version = "1.4.2";
+  version = "1.4.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-P/1Niy1bnw8cQn5PtYUS3IikzIB2I7crwOleC6ohxws=";
+    hash = "sha256-j8zIO0IjhcwCJ6ywrSw9hvjTJmjHx1dSv/W1ZwCq8o8=";
   };
 
   build-system = [ setuptools ];
