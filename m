From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-garmin: 0.1.36 -> 0.1.37
Date: Fri, 28 Aug 2026 04:36:55 +0000
Message-ID: <557247.patch.92159fb8a1b5@nixpkgs.nixlore.dev>
In-Reply-To: <557247@nixpkgs.nixlore.dev>
References: <557247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557247/commits/92159fb8a1b5a1f22fea418c95b464a961c8620a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-garmin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-garmin/default.nix b/pkgs/development/python-modules/ha-garmin/default.nix
index ebc81be94137..2e97b35f48c0 100644
--- a/pkgs/development/python-modules/ha-garmin/default.nix
+++ b/pkgs/development/python-modules/ha-garmin/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-garmin";
-  version = "0.1.36";
+  version = "0.1.37";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "ha-garmin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3KKvrLZ9SB5JToHGvWgkazKOk8MPUpsFFZrC6kBi3Jw=";
+    hash = "sha256-MNFy6nwEaENQ8+IP5vWprUUzrGLnb3Oh1X9VUGI0DIM=";
   };
 
   build-system = [ setuptools ];
