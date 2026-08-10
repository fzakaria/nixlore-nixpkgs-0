From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tortoisehg: 7.0.1 -> 7.2.2
Date: Mon, 10 Aug 2026 19:54:33 +0000
Message-ID: <551248.patch.1e176f23682f@nixpkgs.nixlore.dev>
In-Reply-To: <551248@nixpkgs.nixlore.dev>
References: <551248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551248/commits/1e176f23682fc651ce188a553cec950c8088cef7
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tortoisehg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tortoisehg/package.nix b/pkgs/by-name/to/tortoisehg/package.nix
index 2f1b41657ca5..a7a61b2adcce 100644
--- a/pkgs/by-name/to/tortoisehg/package.nix
+++ b/pkgs/by-name/to/tortoisehg/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "7.0.1";
+  version = "7.2.2";
 in
 python3Packages.buildPythonApplication {
   pname = "tortoisehg";
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication {
 
   src = fetchurl {
     url = "https://www.mercurial-scm.org/release/tortoisehg/targz/tortoisehg-${version}.tar.gz";
-    hash = "sha256-rCDLZ2ppD3Y71c31UNir/1pW1QBJViMP9JdoJiWf0nk=";
+    hash = "sha256-KBLXbiQ2p+mvMM0/U22EQwSj2NIO2i2vI0ZhmF8gc4M=";
   };
 
   build-system = with python3Packages; [ setuptools ];
