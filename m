From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] python3Packages.homeassistant-stubs: 2026.9.0 -> 2026.9.1
Date: Sun, 06 Sep 2026 01:29:01 +0000
Message-ID: <560380.patch.3589a9407d0f@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/3589a9407d0fa1941fba79fb4fe71106a040ca36
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KapJI/homeassistant-stubs/compare/2026.9.0...2026.9.1

Changelog: https://github.com/KapJI/homeassistant-stubs/releases/tag/2026.9.1
---
 pkgs/servers/home-assistant/stubs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/stubs.nix b/pkgs/servers/home-assistant/stubs.nix
index 03a130d266b0..d9996218ef58 100644
--- a/pkgs/servers/home-assistant/stubs.nix
+++ b/pkgs/servers/home-assistant/stubs.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "homeassistant-stubs";
-  version = "2026.9.0";
+  version = "2026.9.1";
   pyproject = true;
 
   disabled = python.version != home-assistant.python3Packages.python.version;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "KapJI";
     repo = "homeassistant-stubs";
     tag = version;
-    hash = "sha256-NHrp3j/vPVFrZVx72QU12DFGOU7G5+nmrMaK2Pg02dI=";
+    hash = "sha256-PAlj4zScClRRn6AbSyurF4Rb8njItAmjbLLP4fLcha0=";
   };
 
   build-system = [
