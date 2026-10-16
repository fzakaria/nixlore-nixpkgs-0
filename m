From: "Santiagolxx" <149891004+santiagolxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cubiclauncher: remove staFF6773 from maintainers
Date: Fri, 16 Oct 2026 03:35:03 +0000
Message-ID: <574690.patch.533f3af82fff@nixpkgs.nixlore.dev>
In-Reply-To: <574690@nixpkgs.nixlore.dev>
References: <574690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574690/commits/533f3af82fffcc72a956b1829b7c971e84f6caff
X-GitHub-Login: santiagolxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 5 -----
 pkgs/by-name/cu/cubiclauncher/package.nix | 1 -
 2 files changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a84624846d47..22a18e31e71c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28028,11 +28028,6 @@
     githubId = 7512804;
     name = "Martin Langlotz";
   };
-  staFF6773 = {
-    github = "staFF6773";
-    githubId = 108166164;
-    name = "Notstaff";
-  };
   stapelberg = {
     name = "Michael Stapelberg";
     github = "stapelberg";
diff --git a/pkgs/by-name/cu/cubiclauncher/package.nix b/pkgs/by-name/cu/cubiclauncher/package.nix
index acc1b14bb017..6aede8ce4ff0 100644
--- a/pkgs/by-name/cu/cubiclauncher/package.nix
+++ b/pkgs/by-name/cu/cubiclauncher/package.nix
@@ -183,7 +183,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       santiagolxx
-      staFF6773
     ];
     mainProgram = "cubiclauncher";
     platforms = [
