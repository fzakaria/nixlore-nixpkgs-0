From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.apscheduler: 3.11.0 -> 3.11.1
Date: Sat, 08 Nov 2025 17:08:01 +0000
Message-ID: <459810.patch.6557f662943a@nixpkgs.nixlore.dev>
In-Reply-To: <459810@nixpkgs.nixlore.dev>
References: <459810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459810/commits/6557f662943a6f0039878dd68fd9805392c9bdd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apscheduler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apscheduler/default.nix b/pkgs/development/python-modules/apscheduler/default.nix
index 028df647f83a..f11fe2e37d8e 100644
--- a/pkgs/development/python-modules/apscheduler/default.nix
+++ b/pkgs/development/python-modules/apscheduler/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "apscheduler";
-  version = "3.11.0";
+  version = "3.11.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "agronholm";
     repo = "apscheduler";
     tag = version;
-    hash = "sha256-tFEm9yXf8CqcipSYtM7JM6WQ5Qm0YtgWhZvZOBAzy+w=";
+    hash = "sha256-3KSW1RdiUXlDTr30Wrc8fYb4rRnlOn6lVhBgz3r1D/4=";
   };
 
   postPatch = ''
