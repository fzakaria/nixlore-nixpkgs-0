From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuls: 0.39.0 -> 0.39.1
Date: Tue, 19 May 2026 21:05:42 +0000
Message-ID: <522069.patch.00fbceb5dfd7@nixpkgs.nixlore.dev>
In-Reply-To: <522069@nixpkgs.nixlore.dev>
References: <522069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522069/commits/00fbceb5dfd7654d5daa152e38f3c5723f81b71e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/future-architect/vuls/compare/v0.39.0...v0.39.1

Changelog: https://github.com/future-architect/vuls/blob/refs/tags/v0.39.1/CHANGELOG.md
---
 pkgs/by-name/vu/vuls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vuls/package.nix b/pkgs/by-name/vu/vuls/package.nix
index 37b71918ab43..7adb085d543e 100644
--- a/pkgs/by-name/vu/vuls/package.nix
+++ b/pkgs/by-name/vu/vuls/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vuls";
-  version = "0.39.0";
+  version = "0.39.1";
 
   src = fetchFromGitHub {
     owner = "future-architect";
     repo = "vuls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pK8bW/1Bq8MCGBRBWt4u6DMFjUitWFbJNr9ekP54X6s=";
+    hash = "sha256-SaQLxWhRgA/RDvfLp4r8r98CQEog5Uwh7WjnQC+Fj+k=";
     fetchSubmodules = true;
   };
 
