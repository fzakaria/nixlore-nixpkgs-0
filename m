From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree: 2.2.1 -> 2.3.1
Date: Mon, 09 Feb 2026 13:24:48 +0000
Message-ID: <488728.patch.7bb3c8fbac03@nixpkgs.nixlore.dev>
In-Reply-To: <488728@nixpkgs.nixlore.dev>
References: <488728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488728/commits/7bb3c8fbac0337d6c74c7514531331b9f3c07061
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/OldManProgrammer/unix-tree/-/compare/2.2.1...2.3.1
---
 pkgs/by-name/tr/tree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree/package.nix b/pkgs/by-name/tr/tree/package.nix
index 8e90869e1fdf..da67f9a37411 100644
--- a/pkgs/by-name/tr/tree/package.nix
+++ b/pkgs/by-name/tr/tree/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tree";
-  version = "2.2.1";
+  version = "2.3.1";
 
   src = fetchFromGitLab {
     owner = "OldManProgrammer";
     repo = "unix-tree";
     rev = finalAttrs.version;
-    hash = "sha256-sC3XdZWJSXyCIYr/Y41ogz5bNBTfwKjOFtYwhayXPhY=";
+    hash = "sha256-ks3bj916tDdizywQnZKNSAfA2AzWh3np2F6QN5eOzIc=";
   };
 
   preConfigure = ''
