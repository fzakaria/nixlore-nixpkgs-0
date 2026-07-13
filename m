From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocstrings: 1.0.4 -> 1.0.6
Date: Mon, 13 Jul 2026 09:45:05 +0000
Message-ID: <541372.patch.0a1aeca7c9dc@nixpkgs.nixlore.dev>
In-Reply-To: <541372@nixpkgs.nixlore.dev>
References: <541372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541372/commits/0a1aeca7c9dc90239bb425f4d4d922bd7e474ee7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocstrings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocstrings/default.nix b/pkgs/development/python-modules/mkdocstrings/default.nix
index b4630e449984..324af7fd74a3 100644
--- a/pkgs/development/python-modules/mkdocstrings/default.nix
+++ b/pkgs/development/python-modules/mkdocstrings/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocstrings";
-  version = "1.0.4";
+  version = "1.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkdocstrings";
     repo = "mkdocstrings";
     tag = finalAttrs.version;
-    hash = "sha256-FBDzTArJGKoJOmOLiYNTA9kshHWqD7zV1nR3sG4sOMk=";
+    hash = "sha256-yHTxD7Su/hlW1Hxac20vr8OpLuEEO8GRu32OhZQWqYo=";
   };
 
   postPatch = ''
