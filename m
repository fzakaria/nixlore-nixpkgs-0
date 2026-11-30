From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bosch-shc-camera-client: 0.7.0 -> 0.8.3
Date: Mon, 30 Nov 2026 06:19:50 +0000
Message-ID: <595404.patch.c4a6402b29c6@nixpkgs.nixlore.dev>
In-Reply-To: <595404@nixpkgs.nixlore.dev>
References: <595404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595404/commits/c4a6402b29c66c0a12a09dd321f9e10bacfcf8be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bosch-shc-camera-client/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bosch-shc-camera-client/default.nix b/pkgs/development/python-modules/bosch-shc-camera-client/default.nix
index 59f1450d135e..7e1c49ca7f3c 100644
--- a/pkgs/development/python-modules/bosch-shc-camera-client/default.nix
+++ b/pkgs/development/python-modules/bosch-shc-camera-client/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bosch-shc-camera-client";
-  version = "0.7.0";
+  version = "0.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosandlt";
     repo = "bosch-shc-camera-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bvDnTmQSNK4uoCljQzeIiFMBCNi9crH1O1cKsKQuZsE=";
+    hash = "sha256-xWRWLo0lHmli4FTLiVbRqBMoGZIgifnUzJSrbsspDKs=";
   };
 
   build-system = [ hatchling ];
