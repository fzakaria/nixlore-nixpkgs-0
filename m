From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterleaks: 1.7.3 -> 1.7.4
Date: Fri, 13 Nov 2026 13:28:48 +0000
Message-ID: <587678.patch.612313bc285b@nixpkgs.nixlore.dev>
In-Reply-To: <587678@nixpkgs.nixlore.dev>
References: <587678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587678/commits/612313bc285b622cde9ccd50ef52ed76aedfe78e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/betterleaks/betterleaks/compare/v1.7.3...v1.7.4

Changelog: https://github.com/betterleaks/betterleaks/releases/tag/v1.7.4
(cherry picked from commit 7baa6adbbf2c735a485994f1c02418b9e885ac58)
---
 pkgs/by-name/be/betterleaks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index 563e5889a304..f70195615e75 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "betterleaks";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "betterleaks";
     repo = "betterleaks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GEAzibwm0ysNlec9Dcp6jT/vogDfrNwRcoCPaTo3Kqw=";
+    hash = "sha256-sGBK0NNxBYtvmNUECWDzaQYIvOYtjOa6oeUQzqBtsJA=";
   };
 
   vendorHash = "sha256-vwy3GJV7MPRxmM7ztwghKit5HZWnz+IyWNX5v/TKkfY=";
