From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohomekit: 4.0.0 -> 4.0.1
Date: Mon, 24 Aug 2026 14:45:16 +0000
Message-ID: <556097.patch.2f2771520430@nixpkgs.nixlore.dev>
In-Reply-To: <556097@nixpkgs.nixlore.dev>
References: <556097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556097/commits/2f27715204304e1c44bda55017ea1e8223b1bb9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Jc2k/aiohomekit/compare/4.0.0...4.0.1

Changelog: https://github.com/Jc2k/aiohomekit/releases/tag/4.0.1
---
 pkgs/development/python-modules/aiohomekit/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
index 2e6dcf45d68c..9c29e7e10b51 100644
--- a/pkgs/development/python-modules/aiohomekit/default.nix
+++ b/pkgs/development/python-modules/aiohomekit/default.nix
@@ -8,7 +8,6 @@
   bleak-retry-connector,
   chacha20poly1305,
   chacha20poly1305-reuseable,
-  commentjson,
   cryptography,
   fetchFromGitHub,
   orjson,
@@ -20,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "aiohomekit";
-  version = "4.0.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Jc2k";
     repo = "aiohomekit";
     tag = version;
-    hash = "sha256-ptfL6MPnjAtKqYbsILzE6u+wkse3/Js4ZME4So3tVmU=";
+    hash = "sha256-ozVIT9JGi4rcW3LRcp1QR1kj0gl5APLv9y4Imqe99yE=";
   };
 
   build-system = [ poetry-core ];
@@ -40,7 +39,6 @@ buildPythonPackage rec {
     bleak-retry-connector
     chacha20poly1305
     chacha20poly1305-reuseable
-    commentjson
     cryptography
     orjson
     zeroconf
