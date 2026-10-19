From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decktape: 3.16.1 -> 3.17.0
Date: Mon, 19 Oct 2026 21:25:44 +0000
Message-ID: <576129.patch.41a3c2e1de6c@nixpkgs.nixlore.dev>
In-Reply-To: <576129@nixpkgs.nixlore.dev>
References: <576129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576129/commits/41a3c2e1de6cbb2f15ef576af09c86a27f6cdabc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decktape/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
index 212229e300b1..e1d86f4d27c5 100644
--- a/pkgs/by-name/de/decktape/package.nix
+++ b/pkgs/by-name/de/decktape/package.nix
@@ -6,16 +6,16 @@
 }:
 buildNpmPackage rec {
   pname = "decktape";
-  version = "3.16.1";
+  version = "3.17.0";
 
   src = fetchFromGitHub {
     owner = "astefanutti";
     repo = "decktape";
     rev = "v${version}";
-    hash = "sha256-ZsNSQlkzIlawQ9FWG9kjz3bDJAx3X5YHv7LESI0tmpc=";
+    hash = "sha256-BA6irs2qksuaIW1b/N/zF2kdyOAM5mY8/YcxlDi0bXE=";
   };
 
-  npmDepsHash = "sha256-B84p4VBaQMZlhwiwXdF9Ijwpn3MisMlOXWc0E+5R5l8=";
+  npmDepsHash = "sha256-EuioTVb4yueju6XlOgQUgqF8Z4ZXC6qqzW/2+fi8DeA=";
   npmPackFlags = [ "--ignore-scripts" ];
 
   dontNpmBuild = true;
