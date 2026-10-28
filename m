From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exercise-timer: update upstream
Date: Wed, 28 Oct 2026 18:06:46 +0000
Message-ID: <580170.patch.3b4544361533@nixpkgs.nixlore.dev>
In-Reply-To: <580170@nixpkgs.nixlore.dev>
References: <580170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580170/commits/3b45443615337dd5a0cf4e99afe808f512c1e35d
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exercise-timer/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ex/exercise-timer/package.nix b/pkgs/by-name/ex/exercise-timer/package.nix
index a5f0e5745d60..08afdd270a82 100644
--- a/pkgs/by-name/ex/exercise-timer/package.nix
+++ b/pkgs/by-name/ex/exercise-timer/package.nix
@@ -4,7 +4,7 @@
   appstream-glib,
   blueprint-compiler,
   desktop-file-utils,
-  fetchFromGitHub,
+  fetchFromGitLab,
   glib,
   gst_all_1,
   gtk4,
@@ -22,12 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "exercise-timer";
   version = "1.9.1";
 
-  src = fetchFromGitHub {
-    owner = "mfep";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
     repo = "exercise-timer";
     tag = "v${finalAttrs.version}";
     hash = "sha256-81bGX5Oa5z5AbtYDzPcSyFsz0/zWcDw/Ky9n+EfnZNo=";
-    fetchLFS = true;
   };
 
   nativeBuildInputs = [
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Timer app for high intensity interval training";
     homepage = "https://apps.gnome.org/Hiit/";
-    changelog = "https://github.com/mfep/exercise-timer/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://gitlab.gnome.org/World/exercise-timer/-/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.gnome-circle ];
     mainProgram = "hiit";
