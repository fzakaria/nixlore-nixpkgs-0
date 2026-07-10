From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.signalslot: remove outdated workaround
Date: Fri, 10 Jul 2026 07:58:49 +0000
Message-ID: <540238.patch.5d683e49fc38@nixpkgs.nixlore.dev>
In-Reply-To: <540238@nixpkgs.nixlore.dev>
References: <540238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540238/commits/5d683e49fc3825debd3bde90595dfc9fef76ddf1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signalslot/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/signalslot/default.nix b/pkgs/development/python-modules/signalslot/default.nix
index 18689588d685..44d1d5f8a541 100644
--- a/pkgs/development/python-modules/signalslot/default.nix
+++ b/pkgs/development/python-modules/signalslot/default.nix
@@ -37,10 +37,6 @@ buildPythonPackage (finalAttrs: {
     six
   ];
 
-  pythonRemoveDeps = [
-    "weakrefmethod" # needed until https://github.com/Numergy/signalslot/pull/17
-  ];
-
   nativeCheckInputs = [
     eventlet
     mock
