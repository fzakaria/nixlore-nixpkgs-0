From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyinputevent: set __structuredAttrs, use sri-hash
Date: Mon, 03 Aug 2026 22:02:25 +0000
Message-ID: <548952.patch.ee1c953397de@nixpkgs.nixlore.dev>
In-Reply-To: <548952@nixpkgs.nixlore.dev>
References: <548952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548952/commits/ee1c953397de0f684497f9651f525365efefa1e2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinputevent/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyinputevent/default.nix b/pkgs/development/python-modules/pyinputevent/default.nix
index 28e6bace109b..4b5be38ea204 100644
--- a/pkgs/development/python-modules/pyinputevent/default.nix
+++ b/pkgs/development/python-modules/pyinputevent/default.nix
@@ -9,13 +9,14 @@ buildPythonPackage {
   pname = "pyinputevent";
   version = "0.1-unstable-2015-10-18";
 
+  __structuredAttrs = true;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ntzrmtthihu777";
     repo = "pyinputevent";
     rev = "d2075fa5db5d8a402735fe788bb33cf9fe272a5b";
-    sha256 = "0rkis0xp8f9jc00x7jb9kbvhdla24z1vl30djqa6wy6fx0cr6sib";
+    hash = "sha256-K2qTGejOeG4Ulg0MusMnQtEG95ppydMBYDI5dDvQcWY=";
   };
 
   build-system = [ setuptools ];
