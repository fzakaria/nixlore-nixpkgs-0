From: "billy4479" <giachi.ellero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qimgv: 1.0.3-unstable-2024-10-11 -> 1.0.3-unstable-2026-01-19
Date: Thu, 19 Feb 2026 11:23:00 +0000
Message-ID: <492063.patch.8955c3a77c8c@nixpkgs.nixlore.dev>
In-Reply-To: <492063@nixpkgs.nixlore.dev>
References: <492063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492063/commits/8955c3a77c8c1047a017ac41a415693dfcaaf486
X-GitHub-Login: billy4479
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qimgv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qi/qimgv/package.nix b/pkgs/by-name/qi/qimgv/package.nix
index aa1fcb7963fb..94c0430be120 100644
--- a/pkgs/by-name/qi/qimgv/package.nix
+++ b/pkgs/by-name/qi/qimgv/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "qimgv";
-  version = "1.0.3-unstable-2024-10-11";
+  version = "1.0.3-unstable-2026-01-19";
 
   src = fetchFromGitHub {
     owner = "easymodo";
     repo = "qimgv";
-    rev = "a4d475fae07847be7c106cb628fb97dad51ab920";
-    sha256 = "sha256-iURUJiPe8hbCnpaf6lk8OVSzVqrJKGab889yOic5yLI=";
+    rev = "3127a2d211b124ad4fcf853d01e6df9323bdfdc3";
+    sha256 = "sha256-avn02kdMyA5PZUSykxgIk1I78zHQ/WKd26tQO8lMOow=";
   };
 
   nativeBuildInputs = [
