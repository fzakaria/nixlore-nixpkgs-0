From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octavePackages.instrument-control: 0.10.0 -> 0.10.1
Date: Sat, 06 Jun 2026 01:16:09 +0000
Message-ID: <528634.patch.78d63060c76d@nixpkgs.nixlore.dev>
In-Reply-To: <528634@nixpkgs.nixlore.dev>
References: <528634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528634/commits/78d63060c76d53430b6593fe4820e6d3ba91c99b
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/octave-modules/instrument-control/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/instrument-control/default.nix b/pkgs/development/octave-modules/instrument-control/default.nix
index 907c8e6b771a..de7a6b18ba8d 100644
--- a/pkgs/development/octave-modules/instrument-control/default.nix
+++ b/pkgs/development/octave-modules/instrument-control/default.nix
@@ -7,13 +7,13 @@
 
 buildOctavePackage rec {
   pname = "instrument-control";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "instrument-control";
     tag = "release-${version}";
-    sha256 = "sha256-eXlH7BFRh4Vq/2LiBsmTvZNhXm4IbeCHK+OsKMQI0tY=";
+    sha256 = "sha256-oasZryYK/KgrIMZWU6j8g24MJMr5R6LwPvuqojAXbm4=";
   };
 
   passthru.updateScript = nix-update-script {
