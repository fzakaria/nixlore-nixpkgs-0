From: "s0ssh" <me@s0s.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tutanota-desktop: adopt
Date: Sun, 24 Aug 2025 18:37:26 +0000
Message-ID: <436544.patch.38f6c9967dcf@nixpkgs.nixlore.dev>
In-Reply-To: <436544@nixpkgs.nixlore.dev>
References: <436544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436544/commits/38f6c9967dcf58965c8021370f97bbbdf99e0959
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1bd6cc5832761dc9cf93ff5ffb1aaf5331b9324)
---
 maintainers/maintainer-list.nix              | 10 +++++-----
 pkgs/by-name/tu/tutanota-desktop/package.nix |  5 ++++-
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 912d2a762e84..fd0d49694adf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21793,11 +21793,11 @@
     githubId = 117505144;
   };
   s0ssh = {
-	name = "s0ssh";
-	email = "me@s0s.sh";
-	github = "s0ssh";
-	githubId = 168315776;
-	keys = [ { fingerprint = "1D34 4976 77AD 462C CA9F  D5F1 FF16 29B1 3E89 9C1A"; } ];
+    name = "s0ssh";
+    email = "me@s0s.sh";
+    github = "s0ssh";
+    githubId = 168315776;
+    keys = [ { fingerprint = "1D34 4976 77AD 462C CA9F  D5F1 FF16 29B1 3E89 9C1A"; } ];
   };
   s1341 = {
     email = "s1341@shmarya.net";
diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 200bb529de23..d5beef0bf130 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -46,7 +46,10 @@ appimageTools.wrapType2 rec {
     changelog = "https://github.com/tutao/tutanota/releases/tag/tutanota-desktop-release-${version}";
     license = licenses.gpl3Only;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = with lib.maintainers; [
+      awwpotato
+      s0ssh
+    ];
     mainProgram = "tutanota-desktop";
     platforms = [ "x86_64-linux" ];
   };
