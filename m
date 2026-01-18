From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop rembo10
Date: Sun, 18 Jan 2026 17:05:12 +0000
Message-ID: <481363.patch.7df3c821e299@nixpkgs.nixlore.dev>
In-Reply-To: <481363@nixpkgs.nixlore.dev>
References: <481363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481363/commits/7df3c821e299f58a2dae0c9a933fc8b3c74f925f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 5 -----
 pkgs/by-name/he/headphones/package.nix | 2 +-
 pkgs/by-name/si/sickgear/package.nix   | 2 +-
 3 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2824b32dccf9..2b456d9609aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22159,11 +22159,6 @@
     githubId = 43930;
     name = "Ricky Elrod";
   };
-  rembo10 = {
-    github = "rembo10";
-    githubId = 801525;
-    name = "rembo10";
-  };
   remcoschrijver = {
     email = "info@writerit.nl";
     matrix = "@remcoschrijver:tchncs.de";
diff --git a/pkgs/by-name/he/headphones/package.nix b/pkgs/by-name/he/headphones/package.nix
index 9f8a4205073a..7d6f60b9dcc0 100644
--- a/pkgs/by-name/he/headphones/package.nix
+++ b/pkgs/by-name/he/headphones/package.nix
@@ -39,7 +39,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Automatic music downloader for SABnzbd";
     license = lib.licenses.gpl3Plus;
     homepage = "https://github.com/rembo10/headphones";
-    maintainers = with lib.maintainers; [ rembo10 ];
+    maintainers = [ ];
     mainProgram = "headphones";
   };
 }
diff --git a/pkgs/by-name/si/sickgear/package.nix b/pkgs/by-name/si/sickgear/package.nix
index 250fc5ff1ac1..a3e413deeed9 100644
--- a/pkgs/by-name/si/sickgear/package.nix
+++ b/pkgs/by-name/si/sickgear/package.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation rec {
     mainProgram = "sickgear";
     license = lib.licenses.gpl3;
     homepage = "https://github.com/SickGear/SickGear";
-    maintainers = with lib.maintainers; [ rembo10 ];
+    maintainers = [ ];
   };
 }
