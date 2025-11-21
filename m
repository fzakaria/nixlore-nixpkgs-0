From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] scipopt-scip: 9.2.4 -> 10.0.0
Date: Fri, 21 Nov 2025 18:31:02 +0000
Message-ID: <463827.patch.b80f23075dad@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/b80f23075dad2c7e90df9716f7ca4c5bc075e255
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-scip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index 6b07a7fe84b3..5636692d7c82 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "scipopt-scip";
-  version = "9.2.4";
+  version = "10.0.0";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "scip";
-    tag = "v${lib.replaceStrings [ "." ] [ "" ] version}";
-    hash = "sha256-nwFRtP63/HPfk9JhcyLKApicgqE9IF+7s5MGGrVJrpM=";
+    tag = "v${version}";
+    hash = "sha256-KW7N2ORspzkaR/gdU//p38BV4GyuhoSIVb6q9RTrCYQ=";
   };
 
   nativeBuildInputs = [ cmake ];
