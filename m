From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.earn-e-p1: 0.2.0 -> 0.3.0
Date: Tue, 15 Sep 2026 10:01:54 +0000
Message-ID: <563532.patch.f901b2b792f6@nixpkgs.nixlore.dev>
In-Reply-To: <563532@nixpkgs.nixlore.dev>
References: <563532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563532/commits/f901b2b792f6843fb17771d0389750326c5a1685
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/earn-e-p1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/earn-e-p1/default.nix b/pkgs/development/python-modules/earn-e-p1/default.nix
index 23104ea92405..2c5eb8439752 100644
--- a/pkgs/development/python-modules/earn-e-p1/default.nix
+++ b/pkgs/development/python-modules/earn-e-p1/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "earn-e-p1";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Miggets7";
     repo = "earn-e-p1";
     tag = finalAttrs.version;
-    hash = "sha256-mLSKtuwgyual/pOqBJWn1E52Crg20m4YKPorxRrulhk=";
+    hash = "sha256-n5ICM2sCcpjgv/sgUeA8W1YGpEgBQzSKeFwGo4abQAg=";
   };
 
   build-system = [ hatchling ];
