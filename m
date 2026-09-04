From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] psst: 0-unstable-2025-11-16 -> 0-unstable-2026-08-18
Date: Fri, 04 Sep 2026 20:00:53 +0000
Message-ID: <559990.patch.342bc62e46a7@nixpkgs.nixlore.dev>
In-Reply-To: <559990@nixpkgs.nixlore.dev>
References: <559990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559990/commits/342bc62e46a7ab5d6bebeda7623878692a77d4eb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpochyla/psst/compare/cae05c43f4aee2c5936375225c4586ea35594835...3c3621aa79f820c737dd899e7e359b1359292466
---
 pkgs/by-name/ps/psst/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
index 500e1bd513a7..03302efe4745 100644
--- a/pkgs/by-name/ps/psst/package.nix
+++ b/pkgs/by-name/ps/psst/package.nix
@@ -33,16 +33,16 @@ let
 in
 rustPlatform.buildRustPackage {
   pname = "psst";
-  version = "0-unstable-2025-11-16";
+  version = "0-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "jpochyla";
     repo = "psst";
-    rev = "cae05c43f4aee2c5936375225c4586ea35594835";
-    hash = "sha256-iCm5lvZq64Dmbe/stkZO0XvX0mWfmzFgl3MeCTI6/hM=";
+    rev = "3c3621aa79f820c737dd899e7e359b1359292466";
+    hash = "sha256-+Wh4dhlfF/hQhDoe/ixoYvA2yVlgUygEgMbeUgWVAG4=";
   };
 
-  cargoHash = "sha256-Q4xMsX6lJK3Or+oKuPOTCec2pe+oBWC33peCE1x7QRg=";
+  cargoHash = "sha256-sJX5iMPXsKE9UmD+WOAYqWTTouSzmiDbZppPtMoGue8=";
 
   # specify the subdirectory of the binary crate to build from the workspace
   buildAndTestSubdir = "psst-gui";
