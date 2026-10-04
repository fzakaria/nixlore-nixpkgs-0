From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ohme: 1.9.1 -> 1.9.2
Date: Sun, 04 Oct 2026 15:58:53 +0000
Message-ID: <570208.patch.4400f6c208c9@nixpkgs.nixlore.dev>
In-Reply-To: <570208@nixpkgs.nixlore.dev>
References: <570208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570208/commits/4400f6c208c91951990670a1e9c68e55ac8332bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dan-r/ohmepy/compare/v1.9.1...v1.9.2

Changelog: https://github.com/dan-r/ohmepy/releases/tag/v1.9.2
---
 pkgs/development/python-modules/ohme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ohme/default.nix b/pkgs/development/python-modules/ohme/default.nix
index f437fb65a9aa..c105355b6fe4 100644
--- a/pkgs/development/python-modules/ohme/default.nix
+++ b/pkgs/development/python-modules/ohme/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ohme";
-  version = "1.9.1";
+  version = "1.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dan-r";
     repo = "ohmepy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MhFDwEu67Gnk9WJCrWKLs3KSk/KryC/QFEpdkZqbgT4=";
+    hash = "sha256-CW8xJmtmvV4KkOghwTr/DEkQv8s48AK4xPfeOh1/pHw=";
   };
 
   build-system = [ setuptools ];
