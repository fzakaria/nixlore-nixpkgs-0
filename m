From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jax-tap: 0.3.0 -> 0.3.1
Date: Wed, 22 Jul 2026 04:31:07 +0000
Message-ID: <544435.patch.eb0633f5aabf@nixpkgs.nixlore.dev>
In-Reply-To: <544435@nixpkgs.nixlore.dev>
References: <544435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544435/commits/eb0633f5aabfb61a2148adcc513728ecde445388
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax-tap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jax-tap/default.nix b/pkgs/development/python-modules/jax-tap/default.nix
index 1a4dcb5e2972..a92bbea958f9 100644
--- a/pkgs/development/python-modules/jax-tap/default.nix
+++ b/pkgs/development/python-modules/jax-tap/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jax-tap";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arcueil";
     repo = "jax-tap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B6Y8+9FXLhHZwQ9ayomffP3P7Uz7zuL52oxzJwCE2hM=";
+    hash = "sha256-xMBiEuACoPFSIlhR+/k4dBCGxqDqN7jkioSmsBlpWYk=";
   };
 
   build-system = [
