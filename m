From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac-unstable: 2.4-unstable-2025-10-26 -> 2.4.0-unstable-2025-12-23
Date: Sun, 28 Dec 2025 22:43:46 +0000
Message-ID: <474902.patch.37a22a0b7429@nixpkgs.nixlore.dev>
In-Reply-To: <474902@nixpkgs.nixlore.dev>
References: <474902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474902/commits/37a22a0b7429df1f67e7fbd636f45809ec4ffd57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43001edf5405e1dd406958c65bbc98c333041b77)
---
 pkgs/by-name/gp/gpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 5603ae754edf..44901b00999f 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -62,12 +62,12 @@ let
     };
   };
   unstable = {
-    version = "2.4-unstable-2025-10-26";
+    version = "2.4.0-unstable-2025-12-23";
     src = fetchFromGitHub {
       owner = "gpac";
       repo = "gpac";
-      rev = "e1a54e81b3befba2b0bffd1d4c1cf50da516c5f3";
-      hash = "sha256-jSMBPuWPmTDCebImdmAcCZl0hEQpJK4QMNGcEXgs3A4=";
+      rev = "035540740e7a9901cd5f5b08ff5df4f31ac28ec2";
+      hash = "sha256-CAP6NYSU+ctjl9BMD22rybNcWVm3eAVDAiZKfp8/xDc=";
     };
     updateScript = unstableGitUpdater {
       tagFormat = "v*";
