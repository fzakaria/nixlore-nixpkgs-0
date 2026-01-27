From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] node-glob: 10.3.3 -> 13.0.0
Date: Tue, 27 Jan 2026 09:42:20 +0000
Message-ID: <484325.patch.b5a7e48319dd@nixpkgs.nixlore.dev>
In-Reply-To: <484325@nixpkgs.nixlore.dev>
References: <484325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484325/commits/b5a7e48319dd83f4c91b733909a75f273d935e60
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-glob/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/node-glob/package.nix b/pkgs/by-name/no/node-glob/package.nix
index fb26994e1aff..64cd019cb811 100644
--- a/pkgs/by-name/no/node-glob/package.nix
+++ b/pkgs/by-name/no/node-glob/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "glob";
-  version = "10.3.3";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "isaacs";
-    repo = "node-glob";
+    repo = "glob-bin";
     rev = "v${version}";
-    hash = "sha256-oLlNhQOnu/hlKjNWa5vjqslz1EarZJOpUEXUB+vGQvc=";
+    hash = "sha256-PW2XzV+vT9NlHAwE3JriEYqoZjsuJFXFk0SlfA/7dIw=";
   };
 
-  npmDepsHash = "sha256-78oODw+CBCk5JRJbDqLqVmzTVImP7Z7o6jRIimDxZDQ=";
+  npmDepsHash = "sha256-BJVDfld/EmeRxHlmPByaQ3BO3PyoeHhklEjztcHFTvg=";
 
   dontNpmBuild = true;
 
@@ -23,8 +23,8 @@ buildNpmPackage rec {
     changelog = "https://github.com/isaacs/node-glob/blob/${src.rev}/changelog.md";
     description = "Little globber for Node.js";
     homepage = "https://github.com/isaacs/node-glob";
-    license = lib.licenses.isc;
-    mainProgram = "glob";
+    license = lib.licenses.blueOak100;
+    mainProgram = "glob-bin";
     maintainers = [ ];
   };
 }
