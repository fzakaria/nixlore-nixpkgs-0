From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.homeassistant-stubs: 2026.3.3 -> 2026.3.4
Date: Tue, 24 Mar 2026 19:40:54 +0000
Message-ID: <503130.patch.35d5007e8a3f@nixpkgs.nixlore.dev>
In-Reply-To: <503130@nixpkgs.nixlore.dev>
References: <503130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503130/commits/35d5007e8a3f61befb0f523b273ae8ddd68e3c47
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KapJI/homeassistant-stubs/compare/2026.3.3...2026.3.4

Changelog: https://github.com/KapJI/homeassistant-stubs/releases/tag/2026.3.4
---
 pkgs/servers/home-assistant/stubs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/stubs.nix b/pkgs/servers/home-assistant/stubs.nix
index e69ba83c5c41..9842f43cc811 100644
--- a/pkgs/servers/home-assistant/stubs.nix
+++ b/pkgs/servers/home-assistant/stubs.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "homeassistant-stubs";
-  version = "2026.3.3";
+  version = "2026.3.4";
   pyproject = true;
 
   disabled = python.version != home-assistant.python.version;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "KapJI";
     repo = "homeassistant-stubs";
     tag = version;
-    hash = "sha256-J3arzNIBwmtvZBoot6niVWAQJitR4novo9qkREfpCu8=";
+    hash = "sha256-yqp/KNhMIfFTlXYWv8lgALNB6soaHOyZvA1gFExYowo=";
   };
 
   build-system = [
