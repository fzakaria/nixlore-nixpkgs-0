From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.holidays: 0.106 -> 0.107
Date: Thu, 22 Oct 2026 11:20:59 +0000
Message-ID: <577289.patch.025f8fbccdba@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/025f8fbccdba039c30c6447d6350386b2537200e
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vacanza/python-holidays/compare/v0.106...v0.107

Changelog: https://github.com/vacanza/holidays/blob/v0.107/CHANGES.md
---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index dd17048c9c11..d2f8426e201a 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "holidays";
-  version = "0.106";
+  version = "0.107";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "python-holidays";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4cPnH8Pli1LoaTGuANVYC5WzTHrMuZ+sAIupSWi+nXY=";
+    hash = "sha256-DPp8gejmRsOYhIT0BZRrYsFHEQGpyWbH+K6BpWEecTE=";
   };
 
   build-system = [
