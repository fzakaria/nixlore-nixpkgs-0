From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework-assertion-engine: 3.5.0 -> 5.0.1
Date: Sat, 07 Nov 2026 05:01:34 +0000
Message-ID: <584279.patch.771b8170f42e@nixpkgs.nixlore.dev>
In-Reply-To: <584279@nixpkgs.nixlore.dev>
References: <584279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584279/commits/771b8170f42ec93e29f52427bbd4c7a2b9e1a355
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotframework-assertion-engine/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-assertion-engine/default.nix b/pkgs/development/python-modules/robotframework-assertion-engine/default.nix
index a84e5e7c7ccb..716948b68cb3 100644
--- a/pkgs/development/python-modules/robotframework-assertion-engine/default.nix
+++ b/pkgs/development/python-modules/robotframework-assertion-engine/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "robotframework-assertion-engine";
-  version = "3.5.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "robotframework_assertion_engine";
     inherit version;
-    hash = "sha256-cY0PP2nt3kirnWAbnT55KsUtGt+nkGQqeI6gn5bVr6g=";
+    hash = "sha256-+MHdJ1cGSAikMlWPRqOV2pQvIj10oRBBn8aJmS+dYA4=";
   };
 
   build-system = [
