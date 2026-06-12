From: "pmeinhold" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] scipopt-ug: remove misleading changelog url
Date: Fri, 12 Jun 2026 12:29:47 +0000
Message-ID: <531024.patch.618470a69d99@nixpkgs.nixlore.dev>
In-Reply-To: <531024@nixpkgs.nixlore.dev>
References: <531024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531024/commits/618470a69d99f8fa6925c9a3024ff0ed8a04a325
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-ug/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
index 28c0b668b0db..a439e8a9259c 100644
--- a/pkgs/by-name/sc/scipopt-ug/package.nix
+++ b/pkgs/by-name/sc/scipopt-ug/package.nix
@@ -14,12 +14,12 @@ stdenv.mkDerivation rec {
   version = "1.0.1";
 
   # To correlate scipVersion and version, check: https://scipopt.org/#news
-  scipVersion = "10.0.1";
+  scipVersion = "10.0.2";
 
   # Take the SCIPOptSuite source since no other source exists publicly.
   src = fetchzip {
     url = "https://github.com/scipopt/scip/releases/download/v${scipVersion}/scipoptsuite-${scipVersion}.tgz";
-    hash = "sha256-U5tbgGCzUkDL/22RwQLQmvCjSAhxehJe0P5rwNupW6Q=";
+    hash = "sha256-y2u/mAbIELAGHXcwF3UQCuzUTmYXgoINxq3wkvZ8imc=";
   };
 
   sourceRoot = "${src.name}/ug";
@@ -37,7 +37,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     maintainers = with lib.maintainers; [ pmeinhold ];
-    changelog = "https://scipopt.org/doc-${scipVersion}/html/RN${lib.versions.major scipVersion}.php";
     description = "Ubiquity Generator framework to parallelize branch-and-bound based solvers";
     license = lib.licenses.lgpl3Plus;
     homepage = "https://ug.zib.de";
