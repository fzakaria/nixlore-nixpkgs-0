From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.appium-python-client: 5.3.1 -> 6.0.0
Date: Sat, 08 Aug 2026 21:11:11 +0000
Message-ID: <550607.patch.44503396bdeb@nixpkgs.nixlore.dev>
In-Reply-To: <550607@nixpkgs.nixlore.dev>
References: <550607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550607/commits/44503396bdeb158c26c6ce8b4b33f0de7b2c08de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/appium-python-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appium-python-client/default.nix b/pkgs/development/python-modules/appium-python-client/default.nix
index 750441a75cdd..a8cbba46584e 100644
--- a/pkgs/development/python-modules/appium-python-client/default.nix
+++ b/pkgs/development/python-modules/appium-python-client/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appium-python-client";
-  version = "5.3.1";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "appium";
     repo = "python-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oZ0J35qX55U2pHa5LUpocKvSLIXAK06i68UYaTNruHM=";
+    hash = "sha256-ARpXFpBufMjboYXsru4I5PDWXNbqJJH3Pj8Oq1sVlMQ=";
   };
 
   build-system = [ hatchling ];
