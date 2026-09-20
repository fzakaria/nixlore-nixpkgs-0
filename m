From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skops: 0.14 -> 0.15
Date: Sun, 20 Sep 2026 08:07:44 +0000
Message-ID: <565167.patch.1b07712dccb4@nixpkgs.nixlore.dev>
In-Reply-To: <565167@nixpkgs.nixlore.dev>
References: <565167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565167/commits/1b07712dccb46d82380738e0b0b74466f4125207
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
index 4c5b6e235b2b..7ea4ebe1fe43 100644
--- a/pkgs/development/python-modules/skops/default.nix
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "skops";
-  version = "0.14";
+  version = "0.15";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "skops-dev";
     repo = "skops";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AyrsXomc3vpfdqsBL51UmGXsjPsAJ+dx3uf3T8nPk/Y=";
+    hash = "sha256-+X5llGP41V+q1BAGEA6Snlt8M9dOS0Bog5XqMeVK0Xs=";
   };
 
   build-system = [ hatchling ];
