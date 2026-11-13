From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261109 -> 1.1.2.20261113
Date: Fri, 13 Nov 2026 20:48:19 +0000
Message-ID: <587836.patch.c748c63eabdf@nixpkgs.nixlore.dev>
In-Reply-To: <587836@nixpkgs.nixlore.dev>
References: <587836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587836/commits/c748c63eabdf544fdca9ade393ebec66685abb17
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261113-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 1ca995eb23a4..f7293aac631b 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261109";
+  version = "1.1.2.20261113";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-ctoWGiOB6ZGniavqSUeyAUgGsFop0lOd4/3B+dXdoVI=";
+    hash = "sha256-41kg4ptC9scW0pgUZYtg7iZzvwIwnKw3VFW1YeHRHaQ=";
   };
 
   postPatch = ''
