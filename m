From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterleaks: 1.8.1 -> 1.9.0
Date: Fri, 13 Nov 2026 14:00:09 +0000
Message-ID: <587691.patch.44b1cad8bb83@nixpkgs.nixlore.dev>
In-Reply-To: <587691@nixpkgs.nixlore.dev>
References: <587691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587691/commits/44b1cad8bb833e750d210b4e66cbb5d585278537
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/betterleaks/betterleaks/compare/v1.8.1...v1.9.0

Changelog: https://github.com/betterleaks/betterleaks/releases/tag/v1.9.0
(cherry picked from commit a583a5663ae46c5b87a2899e698d24714722211f)
---
 pkgs/by-name/be/betterleaks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index a1e8e18afabd..fd8aa02a28ef 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "betterleaks";
-  version = "1.8.1";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "betterleaks";
     repo = "betterleaks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TFWjGY5s1/X3JGCvXiK2n0mkedWvcwzOfWYkVBsFBg8=";
+    hash = "sha256-gMh96BrWI5D0+y3ugA82lJVO0h56euIq8vjD2r+gR9Y=";
   };
 
   vendorHash = "sha256-iawGHP22k96dnpoSMNxlMJ8aHZPOW1Mbaih6vAh3G94=";
