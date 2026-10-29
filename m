From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] moon-buggy: add starryreverie to maintainer list
Date: Thu, 29 Oct 2026 01:02:31 +0000
Message-ID: <580329.patch.9b7c8d052141@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/9b7c8d052141e9c1a650df511bc5bae20680fa45
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4d00e8b36125eecee7c9cdae15e824dcff1f6be)
---
 pkgs/by-name/mo/moon-buggy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moon-buggy/package.nix b/pkgs/by-name/mo/moon-buggy/package.nix
index 714c969afb73..b670cf2ea5b8 100644
--- a/pkgs/by-name/mo/moon-buggy/package.nix
+++ b/pkgs/by-name/mo/moon-buggy/package.nix
@@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple character graphics game where you drive some kind of car across the moon's surface";
     mainProgram = "moon-buggy";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.rybern ];
+    maintainers = [
+      lib.maintainers.rybern
+      lib.maintainers.starryreverie
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     homepage = "https://www.seehuhn.de/pages/moon-buggy";
   };
