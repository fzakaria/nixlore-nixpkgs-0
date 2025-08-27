From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-08-21 -> 0-unstable-2025-08-26
Date: Wed, 27 Aug 2025 13:11:06 +0000
Message-ID: <437513.patch.5fa240e98a4b@nixpkgs.nixlore.dev>
In-Reply-To: <437513@nixpkgs.nixlore.dev>
References: <437513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437513/commits/5fa240e98a4ba019b01d276cfdfbd351d7623105
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 01ca64b30fcf..31e9d61a9caa 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -17,12 +17,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-08-21";
+  version = "0-unstable-2025-08-26";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "7d417bd1b54bfff3c63f2bc2cc486e6b2700a18d";
-    hash = "sha256-9p+Fc21slH0R7YLJOAlVPS+ZPv+I9j745lGYz6+ln/c=";
+    rev = "cf6249c3930608772771c160b5a177c6bcff5801";
+    hash = "sha256-yZA8LsMMvTs/wYW2lO7hl7/79WSk+jL87FMKAcC7/AE=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
