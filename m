From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterhub: 6.1.0 -> 6.1.1
Date: Sat, 31 Oct 2026 01:16:14 +0000
Message-ID: <581215.patch.283e0286ff69@nixpkgs.nixlore.dev>
In-Reply-To: <581215@nixpkgs.nixlore.dev>
References: <581215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581215/commits/283e0286ff6930c0d21bdb5a700f55ff09f5f468
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterhub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index 13f0e3acbf53..b36c0b279fff 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -53,7 +53,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyterhub";
-  version = "6.1.0";
+  version = "6.1.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jupyterhub";
     repo = "jupyterhub";
     tag = finalAttrs.version;
-    hash = "sha256-ffcbBwmK2u0O7UCseoDKMb598KD6edIFwjXnJTku2+4=";
+    hash = "sha256-Spc7uqpxNYa7jm7wIKZAmmPovPjWxpFVL3umlgckZzU=";
   };
 
   npmDeps = fetchNpmDeps {
