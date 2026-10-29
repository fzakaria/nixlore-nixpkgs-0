From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_056/100]_python3Packages.distro-info:_1.14_=E2=86=92_1.2?= =?utf-8?q?0?=
Date: Thu, 29 Oct 2026 01:01:47 +0000
Message-ID: <580329.patch.16a73d02f4b4@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/16a73d02f4b4c17d71661850a35bde781538f0e0
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 2ae443049894921294736ec4efc3b3bdb38dbee7)
---
 pkgs/development/python-modules/distro-info/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distro-info/default.nix b/pkgs/development/python-modules/distro-info/default.nix
index debef819aef3..dbb5549e12e5 100644
--- a/pkgs/development/python-modules/distro-info/default.nix
+++ b/pkgs/development/python-modules/distro-info/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "distro-info";
-  version = "1.14";
+  version = "1.20";
   pyproject = true;
 
   # Not using fetchFromGitLab because it incorrectly sets
   # SOURCE_DATE_EPOCH=315619200 (1980-01-02) and breaks tests.
   src = fetchurl {
     url = "https://salsa.debian.org/debian/distro-info/-/archive/debian/${version}/distro-info-debian-${version}.tar.gz";
-    hash = "sha256-nRLTlDPnll1jvwfg9FSxs9TmImvQkn9DVqSRSOKTAGI=";
+    hash = "sha256-b2vrarnSAiPCiKLymwPANpvldCHyWoh5LZJU3BzpQ60=";
   };
 
   postPatch = ''
