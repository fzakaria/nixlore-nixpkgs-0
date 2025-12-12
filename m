From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] qutebrowser: 3.6.2 -> 3.6.3
Date: Fri, 12 Dec 2025 22:23:28 +0000
Message-ID: <470269.patch.0cc43fd88967@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/0cc43fd889672f0b1f079f394314ecb8214cfa14
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f62c98411819d633476ff9e1acf1f8de52fe2081)
---
 pkgs/by-name/qu/qutebrowser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 5dbda57817f2..fd4cc63cc78c 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -35,7 +35,7 @@ let
       stripRoot = false;
     };
 
-  version = "3.6.2";
+  version = "3.6.3";
 in
 
 python3.pkgs.buildPythonApplication {
@@ -45,7 +45,7 @@ python3.pkgs.buildPythonApplication {
 
   src = fetchurl {
     url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/qutebrowser-${version}.tar.gz";
-    hash = "sha256-GfSkVluSwcCAvLPlW49QLmyWblTrnW9Qgqne0Qy8JJM=";
+    hash = "sha256-bb4oieYevWMAOuQLMZ4egfMG6SToMWxnla5IhAIcL68=";
   };
 
   # Needs tox
