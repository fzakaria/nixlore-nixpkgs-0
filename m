From: "azey" <me@azey.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename romner-set to azey7f
Date: Sat, 27 Sep 2025 14:46:42 +0000
Message-ID: <446661.patch.10abe523aba9@nixpkgs.nixlore.dev>
In-Reply-To: <446661@nixpkgs.nixlore.dev>
References: <446661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446661/commits/10abe523aba99efef36cc00b17a0665697251322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

transed my gender

(cherry picked from commit 0ae083b339093c4e5b0e773b76bc6d5458fc2417)
---
 maintainers/maintainer-list.nix | 20 ++++++++------------
 pkgs/by-name/vp/vpp/package.nix |  2 +-
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cef025323156..a89f9d057ed0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2626,6 +2626,14 @@
     githubId = 426541;
     name = "Tim Kleinschmidt";
   };
+  azey7f = {
+    email = "me@azey.net";
+    github = "azey7f";
+    githubId = 41077433;
+    name = "azey";
+    # assuming my nameservers are up: gpg --auto-key-locate clear,nodefault,cert,dane --locate-keys me@azey.net
+    keys = [ { fingerprint = "2CCB 3403 43FE 8A2B 91CE  7F75 F94F 4A71 C5C2 1E8F"; } ];
+  };
   azuwis = {
     email = "azuwis@gmail.com";
     github = "azuwis";
@@ -21320,18 +21328,6 @@
     githubId = 1217934;
     name = "José Romildo Malaquias";
   };
-  romner-set = {
-    email = "admin@cynosure.red";
-    github = "romner-set";
-    githubId = 41077433;
-    name = "romner-set";
-    keys = [
-      {
-        # uploaded to https://keys.openpgp.org
-        fingerprint = "4B75 244B 0279 9598 FF3B  C21F 95FC 58F1 8CFD FAB0";
-      }
-    ];
-  };
   ronanmacf = {
     email = "macfhlar@tcd.ie";
     github = "RonanMacF";
diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
index 0d1e0b9b1b7f..afb662399342 100644
--- a/pkgs/by-name/vp/vpp/package.nix
+++ b/pkgs/by-name/vp/vpp/package.nix
@@ -125,7 +125,7 @@ stdenv.mkDerivation rec {
     description = "Fast, scalable layer 2-4 multi-platform network stack running in user space";
     homepage = "https://s3-docs.fd.io/vpp/${version}/";
     license = [ lib.licenses.asl20 ];
-    maintainers = with lib.maintainers; [ romner-set ];
+    maintainers = with lib.maintainers; [ azey7f ];
     mainProgram = "vpp";
     platforms = lib.platforms.linux;
   };
