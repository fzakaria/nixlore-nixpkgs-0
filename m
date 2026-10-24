From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.waterfurnace: 1.9.7 -> 1.10.0
Date: Sat, 24 Oct 2026 19:52:09 +0000
Message-ID: <578473.patch.79e747f6d7d2@nixpkgs.nixlore.dev>
In-Reply-To: <578473@nixpkgs.nixlore.dev>
References: <578473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578473/commits/79e747f6d7d2ac5641bff041b1a79fa8898e100d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sdague/waterfurnace/compare/v1.9.7...v1.10.0

Changelog: https://github.com/sdague/waterfurnace/blob/v1.10.0/HISTORY.rst
---
 pkgs/development/python-modules/waterfurnace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/waterfurnace/default.nix b/pkgs/development/python-modules/waterfurnace/default.nix
index 51db12bc0d65..0bffdcfa0cd2 100644
--- a/pkgs/development/python-modules/waterfurnace/default.nix
+++ b/pkgs/development/python-modules/waterfurnace/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "waterfurnace";
-  version = "1.9.7";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sdague";
     repo = "waterfurnace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YiLdjK0c1+cx+gHy3nHZcr66q1dXoln1KSXTXvugRTI=";
+    hash = "sha256-ETQh1aF0bD1i0is03TwsfYLsMg6MWbGNT5Qd9gZfD5U=";
   };
 
   build-system = [ setuptools ];
