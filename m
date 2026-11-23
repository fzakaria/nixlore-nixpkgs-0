From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nexblue-api: 0.1.3 -> 0.1.4
Date: Mon, 23 Nov 2026 22:18:21 +0000
Message-ID: <592303.patch.debdad18cbc4@nixpkgs.nixlore.dev>
In-Reply-To: <592303@nixpkgs.nixlore.dev>
References: <592303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592303/commits/debdad18cbc494d2dd956218c325402395b59e63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nexblue-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nexblue-api/default.nix b/pkgs/development/python-modules/nexblue-api/default.nix
index 24a81942ad98..71fe8290d2e4 100644
--- a/pkgs/development/python-modules/nexblue-api/default.nix
+++ b/pkgs/development/python-modules/nexblue-api/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nexblue-api";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "NexBlue-AB";
     repo = "nexblue-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y9GDSI98n79Kob/Wpxihdi6EK9/bd1wqbpHPYV0vVzA=";
+    hash = "sha256-H3XQhxkK4hu2qmIGgvRSWMMqrHO9YskvkBaZoDWpG9U=";
   };
 
   build-system = [ hatchling ];
