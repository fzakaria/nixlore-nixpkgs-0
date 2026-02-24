From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tracerite: remove redundant `postInstall` command
Date: Tue, 24 Feb 2026 20:59:32 +0000
Message-ID: <493785.patch.42467771a1fa@nixpkgs.nixlore.dev>
In-Reply-To: <493785@nixpkgs.nixlore.dev>
References: <493785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493785/commits/42467771a1fab2373c49f6f21da1f640da26a3a2
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file gets installed automatically.
---
 pkgs/development/python-modules/tracerite/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
index 74efb182bfd9..b73b608b391e 100644
--- a/pkgs/development/python-modules/tracerite/default.nix
+++ b/pkgs/development/python-modules/tracerite/default.nix
@@ -5,7 +5,6 @@
   hatchling,
   hatch-vcs,
   html5tagger,
-  python,
   pytestCheckHook,
   beautifulsoup4,
   torch,
@@ -32,10 +31,6 @@ buildPythonPackage rec {
     html5tagger
   ];
 
-  postInstall = ''
-    cp tracerite/style.css $out/${python.sitePackages}/tracerite
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     beautifulsoup4
