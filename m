From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytrydan: 1.0.4 -> 1.0.5
Date: Sat, 11 Jul 2026 11:46:16 +0000
Message-ID: <540721.patch.90311bece6a4@nixpkgs.nixlore.dev>
In-Reply-To: <540721@nixpkgs.nixlore.dev>
References: <540721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540721/commits/90311bece6a4bdd979e7d51400b2f4686c78eb8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytrydan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytrydan/default.nix b/pkgs/development/python-modules/pytrydan/default.nix
index 2d4f50ef776a..0bf5c31af538 100644
--- a/pkgs/development/python-modules/pytrydan/default.nix
+++ b/pkgs/development/python-modules/pytrydan/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytrydan";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgomes";
     repo = "pytrydan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4+bTRdU8XSxs9Lnh2tSp5i9px+2F80PnnULHYJVeEfE=";
+    hash = "sha256-sWGY7mfHJ+j2C8WAQYXD+cas+0gmsaRrt6PeetWWKV0=";
   };
 
   pythonRelaxDeps = [ "tenacity" ];
