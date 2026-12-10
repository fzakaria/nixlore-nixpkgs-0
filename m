From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clever-tools: 5.5.0 -> 5.6.0
Date: Thu, 10 Dec 2026 04:34:56 +0000
Message-ID: <600154.patch.da2ded010fd4@nixpkgs.nixlore.dev>
In-Reply-To: <600154@nixpkgs.nixlore.dev>
References: <600154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600154/commits/da2ded010fd4834a7cd72a1c9b9835d81e641a47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clever-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
index e8e5ab954c11..c2c669170a65 100644
--- a/pkgs/by-name/cl/clever-tools/package.nix
+++ b/pkgs/by-name/cl/clever-tools/package.nix
@@ -11,7 +11,7 @@
 buildNpmPackage rec {
   pname = "clever-tools";
 
-  version = "5.5.0";
+  version = "5.6.0";
 
   nodejs = nodejs_24;
 
@@ -19,10 +19,10 @@ buildNpmPackage rec {
     owner = "CleverCloud";
     repo = "clever-tools";
     rev = version;
-    hash = "sha256-3WcADnr4zBp2013+M4AdEbLVMMTwm29ICNYuJmO8/j4=";
+    hash = "sha256-JMoGhH+0Ozi0Y/I2IS6P506pVFbRmx9XFtpQDJmSozU=";
   };
 
-  npmDepsHash = "sha256-k85qXk9CFHugPmuXp1NM2zYeqYg6+yCT6dlXx2FIePM=";
+  npmDepsHash = "sha256-XsvEcXnV8ErMWizKlObAtbNfcJ/XGra9U0tU3qisF28=";
 
   nativeBuildInputs = [
     installShellFiles
