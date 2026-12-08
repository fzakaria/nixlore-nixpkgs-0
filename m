From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.statistics: 2.1.3 -> 2.1.4
Date: Tue, 08 Dec 2026 08:35:11 +0000
Message-ID: <599121.patch.61e346a9f1a2@nixpkgs.nixlore.dev>
In-Reply-To: <599121@nixpkgs.nixlore.dev>
References: <599121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599121/commits/61e346a9f1a2cd50ca5855bae505500c153b4ce6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/statistics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
index 99fedf0c1968..a2503b3c9a70 100644
--- a/pkgs/development/octave-modules/statistics/default.nix
+++ b/pkgs/development/octave-modules/statistics/default.nix
@@ -11,13 +11,13 @@
 
 buildOctavePackage rec {
   pname = "statistics";
-  version = "2.1.3";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "statistics";
     tag = "release-${version}";
-    hash = "sha256-Xw2kIeZzQ9Za+JrRcsgcC7qmwnAUTAogAe04CJF7VOs=";
+    hash = "sha256-+YaY24fCO0LrzWcZjmFfCESyCKu1JvwWoDmqlOjnnhA=";
   };
 
   requiredOctavePackages = [
