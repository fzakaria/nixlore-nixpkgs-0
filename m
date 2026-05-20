From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.multiregex: 2.0.3 -> 2.0.4
Date: Wed, 20 May 2026 18:01:18 +0000
Message-ID: <522318.patch.e5c2d65fddaf@nixpkgs.nixlore.dev>
In-Reply-To: <522318@nixpkgs.nixlore.dev>
References: <522318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522318/commits/e5c2d65fddaf7377abc397f4f037eb6240b528f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multiregex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multiregex/default.nix b/pkgs/development/python-modules/multiregex/default.nix
index caa7739cc86c..33e1ecdeebd9 100644
--- a/pkgs/development/python-modules/multiregex/default.nix
+++ b/pkgs/development/python-modules/multiregex/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "multiregex";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quantco";
     repo = "multiregex";
     tag = version;
-    hash = "sha256-S10FJwtFNK4CarE2YAcUM38hRYTDL0Vp4B8NqGvJs5M=";
+    hash = "sha256-BWADzarhnzcz2ZvD33XcQpQIIJ0hmhUT33HyUbB1wH0=";
   };
 
   build-system = [
