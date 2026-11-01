From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual-universal-directorytree: 1.7.0 -> 1.8.0
Date: Sun, 01 Nov 2026 05:53:14 +0000
Message-ID: <581659.patch.9e2bf8cd9926@nixpkgs.nixlore.dev>
In-Reply-To: <581659@nixpkgs.nixlore.dev>
References: <581659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581659/commits/9e2bf8cd9926012a356c69b42ac256ab3769da6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-universal-directorytree/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-universal-directorytree/default.nix b/pkgs/development/python-modules/textual-universal-directorytree/default.nix
index 7d1b64949cef..cffb3a1e3255 100644
--- a/pkgs/development/python-modules/textual-universal-directorytree/default.nix
+++ b/pkgs/development/python-modules/textual-universal-directorytree/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "textual-universal-directorytree";
-  version = "1.7.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "juftin";
     repo = "textual-universal-directorytree";
     tag = "v${version}";
-    hash = "sha256-e9i6P+KQnGbFwCsNiu2eLJFg3fpcR2/vl/FVWOBqWUQ=";
+    hash = "sha256-tVdhnYV6ADuJ3xqnqnjr1Gy/s/djCT36Jbb4XwgYZMI=";
   };
 
   nativeBuildInputs = [ hatchling ];
