From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-bars: 0-unstable-2023-08-08 -> 0-unstable-2023-08-20
Date: Fri, 22 May 2026 00:40:00 +0000
Message-ID: <522854.patch.eaf9d4c4b84d@nixpkgs.nixlore.dev>
In-Reply-To: <522854@nixpkgs.nixlore.dev>
References: <522854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522854/commits/eaf9d4c4b84d92e274cbbc87b64f0b5761353245
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/knadh/git-bars/compare/f15fbc15345d9ef021e5a9b278e352bb532dcee8...8c935c75844512553ae50e396181c422504516d7
---
 pkgs/by-name/gi/git-bars/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git-bars/package.nix b/pkgs/by-name/gi/git-bars/package.nix
index d32977f4bb21..1509e07b77c5 100644
--- a/pkgs/by-name/gi/git-bars/package.nix
+++ b/pkgs/by-name/gi/git-bars/package.nix
@@ -7,17 +7,19 @@
 
 python3Packages.buildPythonApplication {
   pname = "git-bars";
-  version = "0-unstable-2023-08-08";
-  format = "setuptools";
+  version = "0-unstable-2023-08-20";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "knadh";
     repo = "git-bars";
-    rev = "f15fbc15345d9ef021e5a9b278e352bb532dcee8";
-    hash = "sha256-jHP6LqhUQv6hh97tSXAdOruWdtp2FXM6ANlpWoA+fHQ=";
+    rev = "8c935c75844512553ae50e396181c422504516d7";
+    hash = "sha256-aGvioTurv0OPwpBib5O+Nytt6WZqwylhTZHYk5qmCEo=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
     git
     python3Packages.setuptools
   ];
