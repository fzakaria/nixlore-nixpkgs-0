From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dooit: 3.3.3 -> 3.3.4
Date: Sat, 29 Nov 2025 10:38:07 +0000
Message-ID: <466214.patch.06a4749e2253@nixpkgs.nixlore.dev>
In-Reply-To: <466214@nixpkgs.nixlore.dev>
References: <466214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466214/commits/06a4749e22536632ca7c6c51f29a0a958fb972ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dooit-org/dooit/blob/v3.3.4/CHANGELOG.md
Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
(cherry picked from commit 0507912a7e3536acfa479830a9042521b57e78ee)
---
 pkgs/by-name/do/dooit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index aa155143eaa7..f94f9dc90c8f 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -9,17 +9,17 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "dooit";
-  version = "3.3.3";
+  version = "3.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dooit-org";
     repo = "dooit";
     tag = "v${version}";
-    hash = "sha256-MWdih+j7spUVEWXCBzF2J/FVXK0TQ8VhrJNDhNfxpQE=";
+    hash = "sha256-A3l+E9B2fWyNpDzMr8WRiiHD/fIcUzcIwtmur+2Mk0k=";
   };
 
-  build-system = with python3.pkgs; [ poetry-core ];
+  build-system = with python3.pkgs; [ hatchling ];
 
   pythonRelaxDeps = [
     "tzlocal"
