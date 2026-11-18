From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.jax-jumpy: fix pname
Date: Wed, 18 Nov 2026 13:26:46 +0000
Message-ID: <589918.patch.925e635ff39a@nixpkgs.nixlore.dev>
In-Reply-To: <589918@nixpkgs.nixlore.dev>
References: <589918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589918/commits/925e635ff39a3d93cba780b950cf0dd1f4042115
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax-jumpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jax-jumpy/default.nix b/pkgs/development/python-modules/jax-jumpy/default.nix
index 0a126a9884db..05f7ebe5ded6 100644
--- a/pkgs/development/python-modules/jax-jumpy/default.nix
+++ b/pkgs/development/python-modules/jax-jumpy/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  pname = "jumpy";
+  pname = "jax-jumpy";
   version = "1.0.0";
 
   src = fetchFromGitHub {
