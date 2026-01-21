From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.app-model: 0.4.0 -> 0.5.1
Date: Wed, 21 Jan 2026 22:53:29 +0000
Message-ID: <482460.patch.8f710b776559@nixpkgs.nixlore.dev>
In-Reply-To: <482460@nixpkgs.nixlore.dev>
References: <482460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482460/commits/8f710b77655919e8c0cac5a65676e5feb547346f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:
- https://github.com/pyapp-kit/app-model/releases/tag/v0.5.0
- https://github.com/pyapp-kit/app-model/releases/tag/v0.5.1

changes:
- https://github.com/pyapp-kit/app-model/compare/v0.4.0...v0.5.1
---
 pkgs/development/python-modules/app-model/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/app-model/default.nix b/pkgs/development/python-modules/app-model/default.nix
index 29d5d3e2a142..e89a6b09f151 100644
--- a/pkgs/development/python-modules/app-model/default.nix
+++ b/pkgs/development/python-modules/app-model/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "app-model";
-  version = "0.4.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyapp-kit";
     repo = "app-model";
     tag = "v${version}";
-    hash = "sha256-T7aUwdne1rUzhVRotlxDvEBm3mi/frUQziZdLo53Lsg=";
+    hash = "sha256-zKaCxozT6OOPfrXMDic5d5DMb/I9tTiJFlX21Cc1yjY=";
   };
 
   build-system = [
