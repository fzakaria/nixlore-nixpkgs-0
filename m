From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age: 1.3.1 -> 1.3.2
Date: Mon, 31 Aug 2026 16:44:26 +0000
Message-ID: <558469.patch.77074cdc1366@nixpkgs.nixlore.dev>
In-Reply-To: <558469@nixpkgs.nixlore.dev>
References: <558469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558469/commits/77074cdc13660dc1a0b498c6d1e6feabe727bc98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FiloSottile/age/releases/tag/v1.3.2
Diff: https://github.com/FiloSottile/age/compare/v1.3.1...v1.3.2
(cherry picked from commit 6b578c3dd672a2f4fc81225f8275661fdf3c8336)
---
 pkgs/by-name/ag/age/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index ecbb1d9d5309..679e1b12ac9c 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -18,16 +18,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "age";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "age";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qs/q3zQYV0PukABBPf/aU5V1oOhw95NG6K301VYJk8A=";
+    hash = "sha256-A1VUzovKWxwelSc9/xofBwTfbRil9t75fRavb5p2JlA=";
   };
 
-  vendorHash = "sha256-iVDkYXXR2pXlUVywPgVRNMORxOOEhAmzpSM0xqSQMSQ=";
+  vendorHash = "sha256-cNh9U7OjoxewskX/+Ezln+U7p44g2h+Zx1dVKAaK6Ww=";
 
   ldflags = [
     "-s"
