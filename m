From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.garminconnect: 0.3.9 -> 0.3.10
Date: Fri, 14 Aug 2026 06:56:40 +0000
Message-ID: <552555.patch.6a8bc77f1b60@nixpkgs.nixlore.dev>
In-Reply-To: <552555@nixpkgs.nixlore.dev>
References: <552555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552555/commits/6a8bc77f1b6099c26c5c63a4ca3152c4dd81ef2a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cyberjunky/python-garminconnect/compare/0.3.9...0.3.10

Changelog: https://github.com/cyberjunky/python-garminconnect/releases/tag/0.3.10
---
 pkgs/development/python-modules/garminconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index 97057f53b8a3..711bce8ed49c 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "garminconnect";
-  version = "0.3.9";
+  version = "0.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "python-garminconnect";
     tag = finalAttrs.version;
-    hash = "sha256-wXZKnqJwRTuekjUV1UCA02dMGgxs/NHB70b7Fx0o75A=";
+    hash = "sha256-L88p7uni1C1feP9E3UTzCzujtBAAJsjfFv8smieaqGE=";
   };
 
   pythonRelaxDeps = [ "garth" ];
