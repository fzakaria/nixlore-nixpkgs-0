From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.embedding-reader: 1.7.0 -> 1.8.1
Date: Mon, 11 Aug 2025 11:19:22 +0000
Message-ID: <432777.patch.d1430398b52c@nixpkgs.nixlore.dev>
In-Reply-To: <432777@nixpkgs.nixlore.dev>
References: <432777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432777/commits/d1430398b52c6b5dbc4eb2970fd7cf8386b18474
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/embedding-reader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/embedding-reader/default.nix b/pkgs/development/python-modules/embedding-reader/default.nix
index 72a8373ae9e3..43b8535e2008 100644
--- a/pkgs/development/python-modules/embedding-reader/default.nix
+++ b/pkgs/development/python-modules/embedding-reader/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "embedding-reader";
-  version = "1.7.0";
+  version = "1.8.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rom1504";
     repo = "embedding-reader";
     tag = version;
-    hash = "sha256-paN6rAyH3L7qCfWPr5kXo9Xl57gRMhdcDnoyLJ7II2w=";
+    hash = "sha256-D7yrvV6hDqzHaIMhCQ16DhY/8FEr3P4gcT5vV371whs=";
   };
 
   pythonRelaxDeps = [ "pyarrow" ];
