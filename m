From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mmh3: 5.2.1 -> 5.3.1
Date: Sun, 18 Oct 2026 23:28:44 +0000
Message-ID: <575790.patch.b472a6bf7674@nixpkgs.nixlore.dev>
In-Reply-To: <575790@nixpkgs.nixlore.dev>
References: <575790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575790/commits/b472a6bf767472b57182d602e1a56e976db2d6b3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmh3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mmh3/default.nix b/pkgs/development/python-modules/mmh3/default.nix
index 2356305a9fb5..5c5a222d1a26 100644
--- a/pkgs/development/python-modules/mmh3/default.nix
+++ b/pkgs/development/python-modules/mmh3/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "mmh3";
-  version = "5.2.1";
+  version = "5.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hajimes";
     repo = "mmh3";
     tag = "v${version}";
-    hash = "sha256-5a9r2nEuMeVPAEPy7NkG/RNeSsKtKSy2IjEbhBWTaDc=";
+    hash = "sha256-LAxaG0DiWAeymKX8Evl6or6zwO6jJk4D9SSO7wa47Ko=";
   };
 
   build-system = [ setuptools ];
