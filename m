From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.guntamatic: 1.9.3 -> 1.12.0
Date: Thu, 27 Aug 2026 09:11:45 +0000
Message-ID: <556978.patch.f1a399a9e98d@nixpkgs.nixlore.dev>
In-Reply-To: <556978@nixpkgs.nixlore.dev>
References: <556978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556978/commits/f1a399a9e98df4d3e569d0111fad5f9231614146
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guntamatic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guntamatic/default.nix b/pkgs/development/python-modules/guntamatic/default.nix
index 5bc5f7137a48..dbc02676025c 100644
--- a/pkgs/development/python-modules/guntamatic/default.nix
+++ b/pkgs/development/python-modules/guntamatic/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "guntamatic";
-  version = "1.9.3";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JensTimmerman";
     repo = "guntamatic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ldR+cJA1AMcf8ZCY2K/Uok3ZlDCAoXFa0vU8PlSGy00=";
+    hash = "sha256-fpWnlu6t09gfKWw+uYahyKJt6wbXNDN5ILaB2oWum5o=";
   };
 
   build-system = [ setuptools ];
