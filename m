From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] constrict: 26.4 -> 26.10
Date: Sat, 07 Nov 2026 15:11:31 +0000
Message-ID: <584533.patch.0a40ca320c7d@nixpkgs.nixlore.dev>
In-Reply-To: <584533@nixpkgs.nixlore.dev>
References: <584533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584533/commits/0a40ca320c7dcdc3ec882a1e15d4abe6f5b589ad
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/Constrict/-/releases/26.10

diff: https://gitlab.gnome.org/World/Constrict/-/compare/26.4...26.10
---
 pkgs/by-name/co/constrict/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
index 1fcd49ff7f20..996685d3bee3 100644
--- a/pkgs/by-name/co/constrict/package.nix
+++ b/pkgs/by-name/co/constrict/package.nix
@@ -21,7 +21,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "constrict";
-  version = "26.4";
+  version = "26.10";
   pyproject = false; # Built with meson
 
   src = fetchFromGitLab {
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "Constrict";
     tag = finalAttrs.version;
-    hash = "sha256-UYdWPjwemqhGGk+GfTzPc2IpVdCCNerbXnwx31rmZIg=";
+    hash = "sha256-O0Hi9z1+WJ2eIU76kvUnXNDpYgT0eiLccpNA7TCIVF0=";
   };
 
   nativeBuildInputs = [
