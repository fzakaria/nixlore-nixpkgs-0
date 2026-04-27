From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fitbit-web-api: 2.13.5 -> 2.15.0
Date: Mon, 27 Apr 2026 06:20:57 +0000
Message-ID: <513880.patch.4535d6ae8fd4@nixpkgs.nixlore.dev>
In-Reply-To: <513880@nixpkgs.nixlore.dev>
References: <513880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513880/commits/4535d6ae8fd42fecf23f5db006a4bb65e827a68e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fitbit-web-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fitbit-web-api/default.nix b/pkgs/development/python-modules/fitbit-web-api/default.nix
index 7bfb4f5e8749..a5bc5ca0e787 100644
--- a/pkgs/development/python-modules/fitbit-web-api/default.nix
+++ b/pkgs/development/python-modules/fitbit-web-api/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "fitbit-web-api";
-  version = "2.13.5";
+  version = "2.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "fitbit-web-api";
     tag = "v${version}";
-    hash = "sha256-HqlySvC6EGnetrh0t8shapS/ggSRVoI8xPXta2eBqlk=";
+    hash = "sha256-1XqUhQQRTlEOIbZGzRx9CvJVAE50Enu+4fQXpOgNPdA=";
   };
 
   build-system = [ hatchling ];
