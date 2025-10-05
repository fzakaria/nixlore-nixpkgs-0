From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nom: 2.15.0 -> 2.16.2
Date: Sun, 05 Oct 2025 12:51:54 +0000
Message-ID: <448840.patch.32c357f0bf01@nixpkgs.nixlore.dev>
In-Reply-To: <448840@nixpkgs.nixlore.dev>
References: <448840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448840/commits/32c357f0bf013bf1c5e989b021a31483044e7c95
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

  - https://github.com/guyfedwards/nom/releases/tag/v2.16.0
    - feat: Use transactions when storing feeds to local database
    - fix: Correct .gitignore syntax
  - https://github.com/guyfedwards/nom/releases/tag/v2.16.1
    - feat: Enable proxy support
  - https://github.com/guyfedwards/nom/releases/tag/v2.16.2
    - fix: Fix config path handling
---
 pkgs/by-name/no/nom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nom/package.nix b/pkgs/by-name/no/nom/package.nix
index f25625e38ef3..55ab4ab6e061 100644
--- a/pkgs/by-name/no/nom/package.nix
+++ b/pkgs/by-name/no/nom/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule rec {
   pname = "nom";
-  version = "2.15.0";
+  version = "2.16.2";
 
   src = fetchFromGitHub {
     owner = "guyfedwards";
     repo = "nom";
     tag = "v${version}";
-    hash = "sha256-agQG6DIVjR2nVXGMl7ekTvGOpDkszq8FRwNyGcN9/f4=";
+    hash = "sha256-4CpvhcMP71dC1nDpvM9P6ZIeE2d2J90MNMWFYXTVaY4=";
   };
 
   vendorHash = "sha256-d5KTDZKfuzv84oMgmsjJoXGO5XYLVKxOB5XehqgRvYw=";
