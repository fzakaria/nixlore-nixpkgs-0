From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.statistics: 2.1.1 -> 2.1.3
Date: Mon, 16 Nov 2026 23:10:42 +0000
Message-ID: <589227.patch.b3ec5ba28990@nixpkgs.nixlore.dev>
In-Reply-To: <589227@nixpkgs.nixlore.dev>
References: <589227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589227/commits/b3ec5ba289900a891e41774af7c7da1c5c450595
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/statistics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
index 1c8432002fde..99fedf0c1968 100644
--- a/pkgs/development/octave-modules/statistics/default.nix
+++ b/pkgs/development/octave-modules/statistics/default.nix
@@ -11,13 +11,13 @@
 
 buildOctavePackage rec {
   pname = "statistics";
-  version = "2.1.1";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "statistics";
     tag = "release-${version}";
-    hash = "sha256-utWoWwhhdzXairwWMDjM4+ly+5yDA/YhwWbW/fZxwvU=";
+    hash = "sha256-Xw2kIeZzQ9Za+JrRcsgcC7qmwnAUTAogAe04CJF7VOs=";
   };
 
   requiredOctavePackages = [
