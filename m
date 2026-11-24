From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spotipyfree: 1.9.14 -> 1.9.15
Date: Tue, 24 Nov 2026 03:35:25 +0000
Message-ID: <592409.patch.7e00ef6ddd63@nixpkgs.nixlore.dev>
In-Reply-To: <592409@nixpkgs.nixlore.dev>
References: <592409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592409/commits/7e00ef6ddd63942387f34ee41535b401d88e751f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spotipyfree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotipyfree/default.nix b/pkgs/development/python-modules/spotipyfree/default.nix
index bd7c109439c8..c3132e53e662 100644
--- a/pkgs/development/python-modules/spotipyfree/default.nix
+++ b/pkgs/development/python-modules/spotipyfree/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spotipyfree";
-  version = "1.9.14";
+  version = "1.9.15";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Q/SRdBouLNwHtV34c/Z7FZGMHAuVuV6EebNJ3A3OxS4=";
+    hash = "sha256-WlzufieG0ao1MGjwjw0GvfRqRC4u/MfyFkpTPPjsBoU=";
   };
 
   build-system = [ setuptools ];
