From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Mon, 31 Aug 2026 00:05:07 +0000
Message-ID: <558201.patch.75239dd31aef@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201/commits/75239dd31aef3281670ecd1a52bbfbbd30703be9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/statistics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
index 91f0e3fa568a..1c8432002fde 100644
--- a/pkgs/development/octave-modules/statistics/default.nix
+++ b/pkgs/development/octave-modules/statistics/default.nix
@@ -11,13 +11,13 @@
 
 buildOctavePackage rec {
   pname = "statistics";
-  version = "1.8.4";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "statistics";
     tag = "release-${version}";
-    hash = "sha256-aFFGpdcD6ppm/5VYEKd+X2QMRKyU4SkwtJYpK4/L1qI=";
+    hash = "sha256-utWoWwhhdzXairwWMDjM4+ly+5yDA/YhwWbW/fZxwvU=";
   };
 
   requiredOctavePackages = [
