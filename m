From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.html5-parser: 0.4.12 -> 0.5.0
Date: Sun, 27 Sep 2026 23:55:48 +0000
Message-ID: <567701.patch.0a9a617a51d7@nixpkgs.nixlore.dev>
In-Reply-To: <567701@nixpkgs.nixlore.dev>
References: <567701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567701/commits/0a9a617a51d775220e27963854ad801de6da403e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html5-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html5-parser/default.nix b/pkgs/development/python-modules/html5-parser/default.nix
index d8756bd17b7d..a199b3bc7bba 100644
--- a/pkgs/development/python-modules/html5-parser/default.nix
+++ b/pkgs/development/python-modules/html5-parser/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "html5-parser";
-  version = "0.4.12";
+  version = "0.5.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "html5-parser";
     tag = "v${version}";
-    hash = "sha256-0Qn+To/d3+HMx+KhhgJBEHVYPOfIeBnngBraY7r4uSs=";
+    hash = "sha256-ZwgSCE7ukx+nheQJWX5Rzb8i7kmQ0TMmDx181c/60rg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
