From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multitasking: 0.0.11 -> 0.0.12
Date: Mon, 28 Jul 2025 12:15:24 +0000
Message-ID: <429070.patch.18550f494390@nixpkgs.nixlore.dev>
In-Reply-To: <429070@nixpkgs.nixlore.dev>
References: <429070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429070/commits/18550f4943908c3c8e7139855b5c51b35f62cada
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multitasking/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multitasking/default.nix b/pkgs/development/python-modules/multitasking/default.nix
index e5880849da73..edfbece090b1 100644
--- a/pkgs/development/python-modules/multitasking/default.nix
+++ b/pkgs/development/python-modules/multitasking/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "multitasking";
-  version = "0.0.11";
+  version = "0.0.12";
   format = "setuptools";
 
   # GitHub source releases aren't tagged
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TWvDzGX5stynL7Wnh4UKiNro9iDCs2rptVJI5RvNYCY=";
+    hash = "sha256-L7ovqO2MS4XiJ8XdfcQcfWWN47byR5JzFhdaVzSbhNE=";
   };
 
   doCheck = false; # No tests included
