From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylelint: 18.1.0 -> 18.2.0
Date: Mon, 07 Dec 2026 20:58:53 +0000
Message-ID: <598929.patch.7c1a3840a14f@nixpkgs.nixlore.dev>
In-Reply-To: <598929@nixpkgs.nixlore.dev>
References: <598929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598929/commits/7c1a3840a14f518216cbb211dc0d8c7bacc89132
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/st/stylelint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
index 13afe6dfd0cc..2a4551253b61 100644
--- a/pkgs/by-name/st/stylelint/package.nix
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -6,16 +6,16 @@
 }:
 buildNpmPackage rec {
   pname = "stylelint";
-  version = "18.1.0";
+  version = "18.2.0";
 
   src = fetchFromGitHub {
     owner = "stylelint";
     repo = "stylelint";
     tag = version;
-    hash = "sha256-G12boERiERnMJsrXnfcemt77r4Az6GjWYO5YNwlPfOA=";
+    hash = "sha256-iBMBWGjivq11kjYDSlk3mLFRXKCFyI093rU1j/52AqM=";
   };
 
-  npmDepsHash = "sha256-X13MOcV+qWj/YTVL8DfGmnJHgRXYcXTY7u3om/sI5N8=";
+  npmDepsHash = "sha256-SOi9xA0hAElM0SEHEOlu14n16jITzWy9JCIgRA4fKwU=";
 
   npmFlags = [ "--legacy-peer-deps" ];
 
