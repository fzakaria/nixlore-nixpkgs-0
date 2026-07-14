From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eggnog-mapper: 2.1.14 -> 2.1.15
Date: Tue, 14 Jul 2026 12:12:44 +0000
Message-ID: <541779.patch.bd6a51499312@nixpkgs.nixlore.dev>
In-Reply-To: <541779@nixpkgs.nixlore.dev>
References: <541779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541779/commits/bd6a5149931217da2ba48e8070b36dcf34d5d517
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/eggnog-mapper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eg/eggnog-mapper/package.nix b/pkgs/by-name/eg/eggnog-mapper/package.nix
index 704794daac0c..951a41313295 100644
--- a/pkgs/by-name/eg/eggnog-mapper/package.nix
+++ b/pkgs/by-name/eg/eggnog-mapper/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "eggnog-mapper";
-  version = "2.1.14";
+  version = "2.1.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eggnogdb";
     repo = "eggnog-mapper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rjQojz6JA7T03s4PojjXJuDZhdAx9VhPQrlRTGZaYZg=";
+    hash = "sha256-/aRXkBEXBLiw1onWhn0qH2lf1K0RpJiMwaTnf+E4Kv8=";
   };
 
   patches = [
