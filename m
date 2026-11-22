From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.earn-e-p1: 0.3.0 -> 0.4.2
Date: Sun, 22 Nov 2026 15:31:22 +0000
Message-ID: <591765.patch.9c87e16a199f@nixpkgs.nixlore.dev>
In-Reply-To: <591765@nixpkgs.nixlore.dev>
References: <591765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591765/commits/9c87e16a199f8badec20f48e7834ca1e79dbe3da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
