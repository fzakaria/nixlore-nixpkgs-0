From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] python3Packages.earn-e-p1: 0.3.0 -> 0.4.2
Date: Mon, 23 Nov 2026 23:07:32 +0000
Message-ID: <592317.patch.1de16465c91e@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/1de16465c91e6e9cca2d2f728649d611fe42a730
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Miggets7/earn-e-p1/releases/tag/0.4.2
---
 pkgs/development/python-modules/earn-e-p1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/earn-e-p1/default.nix b/pkgs/development/python-modules/earn-e-p1/default.nix
index 2c5eb8439752..fc77744e3752 100644
--- a/pkgs/development/python-modules/earn-e-p1/default.nix
+++ b/pkgs/development/python-modules/earn-e-p1/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "earn-e-p1";
-  version = "0.3.0";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Miggets7";
     repo = "earn-e-p1";
     tag = finalAttrs.version;
-    hash = "sha256-n5ICM2sCcpjgv/sgUeA8W1YGpEgBQzSKeFwGo4abQAg=";
+    hash = "sha256-JDDM1pc9juCxb4sDZ+pksRvbozGuuQEB4t7YXioZDHI=";
   };
 
   build-system = [ hatchling ];
