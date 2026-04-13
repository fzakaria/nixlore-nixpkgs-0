From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.scim2-client: 0.7.3 -> 0.7.5
Date: Mon, 13 Apr 2026 12:02:35 +0000
Message-ID: <509541.patch.28ede2449fe1@nixpkgs.nixlore.dev>
In-Reply-To: <509541@nixpkgs.nixlore.dev>
References: <509541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509541/commits/28ede2449fe109d0e3f929f4282204bd20829639
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-scim/scim2-client/compare/0.7.3...0.7.5

Changelog: https://github.com/python-scim/scim2-client/releases/tag/0.7.5
---
 pkgs/development/python-modules/scim2-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-client/default.nix b/pkgs/development/python-modules/scim2-client/default.nix
index 011338a01859..cb98b3bdbc6c 100644
--- a/pkgs/development/python-modules/scim2-client/default.nix
+++ b/pkgs/development/python-modules/scim2-client/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "scim2-client";
-  version = "0.7.3";
+  version = "0.7.5";
 
   pyproject = true;
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "python-scim";
     repo = "scim2-client";
     tag = version;
-    hash = "sha256-jw8Dp/PekM0JrgxRkN+A896O2twkSDxQpsGsljJFdB0=";
+    hash = "sha256-vySSYdCd7O7wDB3NDzGizhREwBJQdLfaXk6edJ1HqGE=";
   };
 
   postPatch = ''
