From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.faraday-plugins: 1.31.0 -> 1.32.0
Date: Thu, 26 Nov 2026 11:37:41 +0000
Message-ID: <593584.patch.f7ba7770ac24@nixpkgs.nixlore.dev>
In-Reply-To: <593584@nixpkgs.nixlore.dev>
References: <593584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593584/commits/f7ba7770ac24b8793cf7de91abf3639b8e23c7b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/infobyte/faraday_plugins/compare/1.31.0...1.32.0

Changelog: https://github.com/infobyte/faraday_plugins/releases/tag/1.32.0
---
 pkgs/development/python-modules/faraday-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/faraday-plugins/default.nix b/pkgs/development/python-modules/faraday-plugins/default.nix
index e70e6e4d2f2a..13fe9f171e1e 100644
--- a/pkgs/development/python-modules/faraday-plugins/default.nix
+++ b/pkgs/development/python-modules/faraday-plugins/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "faraday-plugins";
-  version = "1.31.0";
+  version = "1.32.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "infobyte";
     repo = "faraday_plugins";
     tag = finalAttrs.version;
-    hash = "sha256-Z2jkw2HS3NNZ0YURHe7sEWpZ8FArDGHEvXvyC3AMaYc=";
+    hash = "sha256-UsAhIQA6ZQE7MW4vAOOkankOs7cFNzYvKjc+a9Dq1PA=";
   };
 
   postPatch = ''
