From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.homeassistant-stubs: 2026.3.2 -> 2026.3.3
Date: Sat, 21 Mar 2026 04:26:54 +0000
Message-ID: <501842.patch.9912f266e3cf@nixpkgs.nixlore.dev>
In-Reply-To: <501842@nixpkgs.nixlore.dev>
References: <501842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501842/commits/9912f266e3cfba9bfdd5fc07a0f730adefef53f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KapJI/homeassistant-stubs/compare/2026.3.2...2026.3.3

Changelog: https://github.com/KapJI/homeassistant-stubs/releases/tag/2026.3.3
---
 pkgs/servers/home-assistant/stubs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/stubs.nix b/pkgs/servers/home-assistant/stubs.nix
index eb035980df09..e69ba83c5c41 100644
--- a/pkgs/servers/home-assistant/stubs.nix
+++ b/pkgs/servers/home-assistant/stubs.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "homeassistant-stubs";
-  version = "2026.3.2";
+  version = "2026.3.3";
   pyproject = true;
 
   disabled = python.version != home-assistant.python.version;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "KapJI";
     repo = "homeassistant-stubs";
     tag = version;
-    hash = "sha256-7nTKvRChvxGSDaQXnivd/6RKA466ygYMpezjS79Q0qE=";
+    hash = "sha256-J3arzNIBwmtvZBoot6niVWAQJitR4novo9qkREfpCu8=";
   };
 
   build-system = [
