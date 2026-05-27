From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.msgraph-sdk: 1.56.0 -> 1.57.0
Date: Wed, 27 May 2026 09:37:54 +0000
Message-ID: <524759.patch.df1b4de1af8b@nixpkgs.nixlore.dev>
In-Reply-To: <524759@nixpkgs.nixlore.dev>
References: <524759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524759/commits/df1b4de1af8b6ee68665431e30077ff05e6fb944
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoftgraph/msgraph-sdk-python/compare/v1.56.0...v1.57.0

Changelog: https://github.com/microsoftgraph/msgraph-sdk-python/blob/v1.57.0/CHANGELOG.md
---
 pkgs/development/python-modules/msgraph-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msgraph-sdk/default.nix b/pkgs/development/python-modules/msgraph-sdk/default.nix
index a4eb8c5a5fb8..0e63bc571c28 100644
--- a/pkgs/development/python-modules/msgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/msgraph-sdk/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msgraph-sdk";
-  version = "1.56.0";
+  version = "1.57.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoftgraph";
     repo = "msgraph-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y2PX07IzHO3wjVEYUw1o6vb1cr1pa8BJIR9Uliho3lQ=";
+    hash = "sha256-zo1yRUv8f3zQYOhXFZli171V91iHHhLA16vVzsSFXB8=";
   };
 
   build-system = [ flit-core ];
