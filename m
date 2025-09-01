From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multivolumefile: 0.2.3 -> 0.2.2
Date: Mon, 01 Sep 2025 19:24:47 +0000
Message-ID: <439300.patch.2d74f2a6ad2e@nixpkgs.nixlore.dev>
In-Reply-To: <439300@nixpkgs.nixlore.dev>
References: <439300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439300/commits/2d74f2a6ad2e7a0c0ecb9b39cfaad497d29ce4ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multivolumefile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
index 5ae5bacb33f4..17e570375bcc 100644
--- a/pkgs/development/python-modules/multivolumefile/default.nix
+++ b/pkgs/development/python-modules/multivolumefile/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "multivolumefile";
-  version = "0.2.3";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "miurahr";
     repo = "multivolume";
     tag = "v${version}";
-    hash = "sha256-7gjfF7biQZOcph2dfwi2ouDn/uIYik/KBQ0k6u5Ne+Q=";
+    hash = "sha256-zkiYnTB9yNhkM44ScZP/h6aHqmG5JSDPP4vpptfSa3g=";
   };
 
   postPatch =
