From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: 1.5.0 -> 1.5.2
Date: Mon, 20 Oct 2025 07:35:16 +0000
Message-ID: <453767.patch.e76e2ea51d4b@nixpkgs.nixlore.dev>
In-Reply-To: <453767@nixpkgs.nixlore.dev>
References: <453767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453767/commits/e76e2ea51d4b40a9fbafacfc79f1444ecee0d940
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AsahiLinux/m1n1/compare/v1.5.0...v1.5.2

Changelog: https://github.com/AsahiLinux/m1n1/releases/tag/v1.5.2
---
 pkgs/by-name/m1/m1n1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 868003eaaa35..960f27cef605 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "m1n1";
-  version = "1.5.0";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "m1n1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J1PZVaEdI6gx/qzsoVW1ehRQ/ZDKzdC1NgIGgBqxQ+0=";
+    hash = "sha256-/TQpR/3OUM4OIrfv6cBgZigyLR0VKw6Rd1v9465wy3o=";
   };
 
   postPatch = lib.optionalString (customLogo != null) ''
