From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 31.9.0 -> 31.11.0
Date: Tue, 01 Dec 2026 08:48:04 +0000
Message-ID: <596017.patch.1d27a910486a@nixpkgs.nixlore.dev>
In-Reply-To: <596017@nixpkgs.nixlore.dev>
References: <596017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596017/commits/1d27a910486acfabb8e14e9f5ff6cd6263802947
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WyattBlue/auto-editor/compare/31.9.0...31.11.0

Changelog: https://github.com/WyattBlue/auto-editor/releases/tag/31.11.0
---
 pkgs/by-name/au/auto-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index 1d3383b4bbb9..74be7ca1fadf 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -20,13 +20,13 @@
 
 buildNimPackage rec {
   pname = "auto-editor";
-  version = "31.9.0";
+  version = "31.11.0";
 
   src = fetchFromGitHub {
     owner = "WyattBlue";
     repo = "auto-editor";
     tag = version;
-    hash = "sha256-F7br3bk0lpzPaIHnXMpGIbla2IriDyc2nyITjqj9O6Q=";
+    hash = "sha256-HNJ7yvM9RjOFwDgmGgzxPXq76KeQXNMUnjvYytF8uhA=";
   };
 
   lockFile = ./lock.json;
