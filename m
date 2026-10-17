From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysuezv2: 2.0.7 -> 2.0.8
Date: Sat, 17 Oct 2026 05:23:53 +0000
Message-ID: <575133.patch.a59d524ef26b@nixpkgs.nixlore.dev>
In-Reply-To: <575133@nixpkgs.nixlore.dev>
References: <575133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575133/commits/a59d524ef26b0f1d2da446691e0733046730a7ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysuezv2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysuezv2/default.nix b/pkgs/development/python-modules/pysuezv2/default.nix
index d2c7679adc5d..5894eb5ecd99 100644
--- a/pkgs/development/python-modules/pysuezv2/default.nix
+++ b/pkgs/development/python-modules/pysuezv2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pysuezv2";
-  version = "2.0.7";
+  version = "2.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jb101010-2";
     repo = "pySuez";
     tag = version;
-    hash = "sha256-nPRHpT5j/AAxhCJen4mFzoyUWi/+0hIWK2dnpfhP/Gk=";
+    hash = "sha256-5+6vv6mZ7wEb2BX5fso8h8a7/wb376BJzJEGBlEBKaU=";
   };
 
   build-system = [ hatchling ];
