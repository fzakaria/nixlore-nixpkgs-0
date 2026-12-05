From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.switchbot-api: 2.14.0 -> 3.0.0
Date: Sat, 05 Dec 2026 10:45:35 +0000
Message-ID: <597882.patch.8f344113d7be@nixpkgs.nixlore.dev>
In-Reply-To: <597882@nixpkgs.nixlore.dev>
References: <597882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597882/commits/8f344113d7be58688c0267ffb9d4707b6ad87e7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/switchbot-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/switchbot-api/default.nix b/pkgs/development/python-modules/switchbot-api/default.nix
index 1b0ea8eef55b..9fde81a665e7 100644
--- a/pkgs/development/python-modules/switchbot-api/default.nix
+++ b/pkgs/development/python-modules/switchbot-api/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "switchbot-api";
-  version = "2.14.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SeraphicCorp";
     repo = "py-switchbot-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0RNGDe733cxKRjY3DhfHyIEVmXJ2KRd0EJH4+0GJhao=";
+    hash = "sha256-wsXyHybWN3vD5U4XC0rHV6jtIMiSGhR1LJ+pM9Z+Rlw=";
   };
 
   build-system = [ poetry-core ];
