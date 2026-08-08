From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spotipyfree: 1.9.13 -> 1.9.14
Date: Sat, 08 Aug 2026 22:51:36 +0000
Message-ID: <550628.patch.b4097cb14747@nixpkgs.nixlore.dev>
In-Reply-To: <550628@nixpkgs.nixlore.dev>
References: <550628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550628/commits/b4097cb14747c1ef3e0b6041a93171b51b76fc2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spotipyfree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotipyfree/default.nix b/pkgs/development/python-modules/spotipyfree/default.nix
index 3647ba670a63..bd7c109439c8 100644
--- a/pkgs/development/python-modules/spotipyfree/default.nix
+++ b/pkgs/development/python-modules/spotipyfree/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spotipyfree";
-  version = "1.9.13";
+  version = "1.9.14";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-jbeZNoB1Sep73ccJaggFZb2AGq5OSZf6f/OzWwFB+pA=";
+    hash = "sha256-Q/SRdBouLNwHtV34c/Z7FZGMHAuVuV6EebNJ3A3OxS4=";
   };
 
   build-system = [ setuptools ];
