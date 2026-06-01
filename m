From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slothy: 0.2.0 -> 0.2.1
Date: Mon, 01 Jun 2026 18:50:18 +0000
Message-ID: <526830.patch.593164e8f8d8@nixpkgs.nixlore.dev>
In-Reply-To: <526830@nixpkgs.nixlore.dev>
References: <526830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526830/commits/593164e8f8d8e137bb603a2fb00bb9245302003c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slothy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slothy/default.nix b/pkgs/development/python-modules/slothy/default.nix
index f3e9b53ede81..fa35bc5d3ec0 100644
--- a/pkgs/development/python-modules/slothy/default.nix
+++ b/pkgs/development/python-modules/slothy/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "slothy";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slothy-optimizer";
     repo = "slothy";
     tag = version;
-    hash = "sha256-1seD/wqAyEcv5HJFO8j53ARd64fddGropA6xk0dq2yk=";
+    hash = "sha256-/xjOhf/Z4IQjrI05IfLWurZ0x0zTH97pr9F8dtEEsbA=";
   };
 
   build-system = [ setuptools ];
