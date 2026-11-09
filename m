From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterleaks: 1.9.0 -> 1.10.0
Date: Mon, 09 Nov 2026 12:14:55 +0000
Message-ID: <585419.patch.b662133ccffa@nixpkgs.nixlore.dev>
In-Reply-To: <585419@nixpkgs.nixlore.dev>
References: <585419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585419/commits/b662133ccffa7028c4098dc1180c9416dc101082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/betterleaks/betterleaks/compare/v1.9.0...v1.10.0

Changelog: https://github.com/betterleaks/betterleaks/releases/tag/v1.10.0
---
 pkgs/by-name/be/betterleaks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index 0472f0d4db6d..50d85dd50003 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "betterleaks";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "betterleaks";
     repo = "betterleaks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gMh96BrWI5D0+y3ugA82lJVO0h56euIq8vjD2r+gR9Y=";
+    hash = "sha256-mKjF+HhzHBtCeEq3mqjEl8E2CYODgb5SNMdKkBwFXuA=";
   };
 
   vendorHash = "sha256-iawGHP22k96dnpoSMNxlMJ8aHZPOW1Mbaih6vAh3G94=";
