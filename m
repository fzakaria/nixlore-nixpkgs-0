From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyhelty: 0.2.0 -> 0.3.0
Date: Thu, 16 Jul 2026 02:26:02 +0000
Message-ID: <542440.patch.30c066ab2f36@nixpkgs.nixlore.dev>
In-Reply-To: <542440@nixpkgs.nixlore.dev>
References: <542440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542440/commits/30c066ab2f3672bc31dccea69c920371e3e07e6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhelty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhelty/default.nix b/pkgs/development/python-modules/pyhelty/default.nix
index f015cd4c58e9..73ad70ca8c1f 100644
--- a/pkgs/development/python-modules/pyhelty/default.nix
+++ b/pkgs/development/python-modules/pyhelty/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyhelty";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ebaschiera";
     repo = "pyhelty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w7RbTXab6CPQ4yispLa8t/wcx0bZQ1rXiXPhpqVH17k=";
+    hash = "sha256-mNUiVly29UIrD4woLY7IX45Ts5VXNmZw9toJ4zb39Jw=";
   };
 
   build-system = [ hatchling ];
