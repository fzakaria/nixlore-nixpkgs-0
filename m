From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-10-31 -> 0-unstable-2025-11-03
Date: Tue, 04 Nov 2025 03:33:42 +0000
Message-ID: <458331.patch.35959258844e@nixpkgs.nixlore.dev>
In-Reply-To: <458331@nixpkgs.nixlore.dev>
References: <458331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458331/commits/35959258844ef8124f4dcda4da9012ae47e366ba
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b412839c20ee..984e77fe6d98 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-10-31";
+  version = "0-unstable-2025-11-03";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "91a03818a6eb45508d042c91cb4cf21a331296f1";
-    hash = "sha256-cjyGeTLfv8CpW8OuyPDG3KKYJ6N7u2EUhMFTGTGOIPM=";
+    rev = "0e56ea3ccab064118f42687772368bc66f03f85e";
+    hash = "sha256-D7W0HSiHk5LpZ+y1pZCrEsfYEQPVD9qrrbu+3MhjEYo=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
