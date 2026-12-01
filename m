From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mautrix: 0.21.1 -> 0.21.2
Date: Tue, 01 Dec 2026 08:25:15 +0000
Message-ID: <596007.patch.acdb6b54dc4d@nixpkgs.nixlore.dev>
In-Reply-To: <596007@nixpkgs.nixlore.dev>
References: <596007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596007/commits/acdb6b54dc4d2366efae6c77f32ee07a9ca6ef68
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd0ebea4440f3d9c3eb0c289ab321db278368fd4)
---
 pkgs/development/python-modules/mautrix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 8a171a1b1156..66e5a430c989 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "mautrix";
-  version = "0.21.1";
+  version = "0.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "python";
     tag = "v${version}";
-    hash = "sha256-7N6WiIvBWWSK+cNLtKOryUiJG3aILFy3RqfmkbKbY70=";
+    hash = "sha256-pFOuM8N9+GW+9u0rFA8ubDs+x8M2BkYx/ib3Z2WzWkU=";
   };
 
   build-system = [ setuptools ];
