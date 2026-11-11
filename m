From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/jetbrains: remove leona
Date: Wed, 11 Nov 2026 22:07:45 +0000
Message-ID: <586933.patch.d780d0023831@nixpkgs.nixlore.dev>
In-Reply-To: <586933@nixpkgs.nixlore.dev>
References: <586933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586933/commits/d780d0023831fd685e3669acaad646ca4d094437
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use JetBrains IDEs anymore for a while now and soon won't have a
license anymore. As it's a propietary software, I don't want to maintain
it anymore.

(cherry picked from commit 609dcb532912985a3850bbf5e6dac5fda3a43de0)
---
 ci/OWNERS                 | 2 +-
 maintainers/team-list.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index b7a31ce4b0e5..62dcb4ee4c65 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -260,7 +260,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/top-level/java-packages.nix @NixOS/java
 
 # Jetbrains
-/pkgs/applications/editors/jetbrains @leona-ya @theCapypara
+/pkgs/applications/editors/jetbrains @theCapypara
 
 # Licenses
 /lib/licenses @alyssais @emilazy @jopejoe1
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index b2c1bc6ab438..8ad68ff36093 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -377,7 +377,6 @@ with lib.maintainers;
 
   jetbrains = {
     members = [
-      leona
       theCapypara
       jamesward
     ];
