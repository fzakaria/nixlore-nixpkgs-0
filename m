From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/jetbrains: remove leona
Date: Wed, 11 Nov 2026 20:42:27 +0000
Message-ID: <586898.patch.609dcb532912@nixpkgs.nixlore.dev>
In-Reply-To: <586898@nixpkgs.nixlore.dev>
References: <586898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586898/commits/609dcb532912985a3850bbf5e6dac5fda3a43de0
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use JetBrains IDEs anymore for a while now and soon won't have a
license anymore. As it's a propietary software, I don't want to maintain
it anymore.
---
 ci/OWNERS                 | 2 +-
 maintainers/team-list.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 481f11a1b709..4d9b304a58a8 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -259,7 +259,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/top-level/java-packages.nix @NixOS/java
 
 # Jetbrains
-/pkgs/applications/editors/jetbrains @leona-ya @theCapypara
+/pkgs/applications/editors/jetbrains @theCapypara
 
 # Licenses
 /lib/licenses @alyssais @emilazy @jopejoe1
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4baa2c4a5c53..82cb43f7cacd 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -379,7 +379,6 @@ with lib.maintainers;
 
   jetbrains = {
     members = [
-      leona
       theCapypara
       jamesward
     ];
