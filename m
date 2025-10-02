From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add an Agda team
Date: Thu, 02 Oct 2025 09:32:38 +0000
Message-ID: <447957.patch.9ea1f78ff8dd@nixpkgs.nixlore.dev>
In-Reply-To: <447957@nixpkgs.nixlore.dev>
References: <447957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447957/commits/9ea1f78ff8ddaf9e57cf50ca9c60f499a1682e62
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                 |  7 +++++++
 maintainers/team-list.nix | 11 +++++++++++
 2 files changed, 18 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 65fca06c3879..49a4b4c7dbb7 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -333,6 +333,13 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/development/dhall-modules      @Gabriella439 @Profpatsch
 /pkgs/development/interpreters/dhall @Gabriella439 @Profpatsch
 
+# Agda
+/pkgs/build-support/agda                  @NixOS/agda
+/pkgs/top-level/agda-packages.nix         @NixOS/agda
+/pkgs/development/libraries/agda          @NixOS/agda
+/doc/languages-frameworks/agda.section.md @NixOS/agda
+/nixos/tests/agda.nix                     @NixOS/agda
+
 # Idris
 /pkgs/development/idris-modules @Infinisil
 /pkgs/development/compilers/idris2 @mattpolzin
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4091318ce1ff..d279a5834d78 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -45,6 +45,17 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  agda = {
+    members = [
+      alexarice
+      ncfavier
+      phijor
+      turion
+    ];
+    scope = "Maintain Agda-related packages and modules.";
+    shortName = "Agda";
+  };
+
   android = {
     members = [
       adrian-gierakowski
