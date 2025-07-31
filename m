From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] windows.pthreads: Add windows team to meta.teams, add RossSmyth to maintainers.
Date: Thu, 31 Jul 2025 19:51:10 +0000
Message-ID: <429938.patch.4414f93840e6@nixpkgs.nixlore.dev>
In-Reply-To: <429938@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938/commits/4414f93840e68c1f7ebf1057b609a33388215965
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/pthread-w32/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/windows/pthread-w32/default.nix b/pkgs/os-specific/windows/pthread-w32/default.nix
index 0db99bf4c97d..2f49156370ee 100644
--- a/pkgs/os-specific/windows/pthread-w32/default.nix
+++ b/pkgs/os-specific/windows/pthread-w32/default.nix
@@ -26,11 +26,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "POSIX threads library for Windows";
     homepage = "https://sourceware.org/pthreads-win32";
-    license = licenses.lgpl21Plus;
-    maintainers = [ ];
-    platforms = platforms.windows;
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.RossSmyth ];
+    platforms = lib.platforms.windows;
+    teams = [ lib.teams.windows ];
   };
 }
