From: "pmeinhold" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] scipopt-ug: 1.0.0 -> 1.0.1
Date: Tue, 10 Feb 2026 13:58:43 +0000
Message-ID: <489095.patch.78cddaa87c2c@nixpkgs.nixlore.dev>
In-Reply-To: <489095@nixpkgs.nixlore.dev>
References: <489095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489095/commits/78cddaa87c2c692977e3eb93e573a5883ec2deb0
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-ug/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
index 61fa4a225bfb..6e1ff4653aac 100644
--- a/pkgs/by-name/sc/scipopt-ug/package.nix
+++ b/pkgs/by-name/sc/scipopt-ug/package.nix
@@ -11,15 +11,15 @@
 
 stdenv.mkDerivation rec {
   pname = "scipopt-ug";
-  version = "1.0.0";
+  version = "1.0.1";
 
   # To correlate scipVersion and version, check: https://scipopt.org/#news
-  scipVersion = "10.0.0";
+  scipVersion = "10.0.1";
 
   # Take the SCIPOptSuite source since no other source exists publicly.
   src = fetchzip {
     url = "https://github.com/scipopt/scip/releases/download/v${scipVersion}/scipoptsuite-${scipVersion}.tgz";
-    hash = "sha256-Nskb8quLsox7igz1UZCfd+VjR9Q8/oa8dZBYjAdc1EU=";
+    hash = "sha256-U5tbgGCzUkDL/22RwQLQmvCjSAhxehJe0P5rwNupW6Q=";
   };
 
   sourceRoot = "${src.name}/ug";
