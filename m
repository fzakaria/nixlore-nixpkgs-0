From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] octavePackages.statistics: 1.8.0 -> 1.8.2
Date: Tue, 03 Feb 2026 01:32:37 +0000
Message-ID: <486455.patch.ca16bfb7447a@nixpkgs.nixlore.dev>
In-Reply-To: <486455@nixpkgs.nixlore.dev>
References: <486455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486455/commits/ca16bfb7447a337850a95b6f7fddd2cbd63c14dc
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use octavePackages.datatypes.
---
 pkgs/development/octave-modules/statistics/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
index 290df7cb3873..cc9225a3474d 100644
--- a/pkgs/development/octave-modules/statistics/default.nix
+++ b/pkgs/development/octave-modules/statistics/default.nix
@@ -3,21 +3,23 @@
   lib,
   fetchFromGitHub,
   io,
+  datatypes,
 }:
 
 buildOctavePackage rec {
   pname = "statistics";
-  version = "1.8.0";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "statistics";
     tag = "release-${version}";
-    hash = "sha256-4nwkrnYaFdBkLLbIUJX0U4tytHrSIKltWu7Srx43K5g=";
+    hash = "sha256-5wUQLIMr1X07Yi4AANBFjd0izDzGNsI5ccY7IherB3I=";
   };
 
   requiredOctavePackages = [
     io
+    datatypes
   ];
 
   meta = {
