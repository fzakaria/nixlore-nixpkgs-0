From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpaca: 9.0.5 -> 9.2.0
Date: Wed, 18 Feb 2026 22:46:51 +0000
Message-ID: <491896.patch.a31d5264705b@nixpkgs.nixlore.dev>
In-Reply-To: <491896@nixpkgs.nixlore.dev>
References: <491896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491896/commits/a31d5264705b8b64ca65c7027868a8a8f3972903
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index ec9c8070dda4..ef4ce1742c97 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -33,14 +33,14 @@ let
 in
 pythonPackages.buildPythonApplication rec {
   pname = "alpaca";
-  version = "9.0.5";
+  version = "9.2.0";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Alpaca";
     tag = version;
-    hash = "sha256-fN4WKYpsgkYIhPLU7Ckcroo2S0lzX5cGN6uvYS4lG50=";
+    hash = "sha256-/FpeizUrO7WSfcOfBkM0IIdu0rc7UvLXXP2y/tunxeo=";
   };
 
   postPatch = ''
@@ -87,6 +87,7 @@ pythonPackages.buildPythonApplication rec {
       gst-python
       opencv4
       zstandard
+      pythonPackages.ollama
     ]
     ++ lib.concatAttrValues optional-dependencies;
 
