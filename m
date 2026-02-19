From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] janet: 1.40.1 -> 1.41.2
Date: Thu, 19 Feb 2026 11:36:28 +0000
Message-ID: <492068.patch.b22917fa0516@nixpkgs.nixlore.dev>
In-Reply-To: <492068@nixpkgs.nixlore.dev>
References: <492068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492068/commits/b22917fa0516f3728485639dd41da2eda2ed3ac9
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-2240 / https://github.com/NixOS/nixpkgs/issues/488991
* CVE-2026-2241 / https://github.com/NixOS/nixpkgs/issues/488992
* CVE-2026-2242 / https://github.com/NixOS/nixpkgs/issues/488995

Changes:
https://github.com/janet-lang/janet/releases/tag/v1.41.2
https://github.com/janet-lang/janet/releases/tag/v1.41.1
---
 pkgs/development/interpreters/janet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index e6fe34cfe489..7426b92f3151 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "janet";
-  version = "1.40.1";
+  version = "1.41.2";
 
   src = fetchFromGitHub {
     owner = "janet-lang";
     repo = "janet";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-BV5hVg85QgN8DXiMF2kA3IQNuvWjcsyciiuQP5+c+7c=";
+    hash = "sha256-sNRhcGG8JysmPHHXeRkYCt7qA75U6flptUEWWun+rDs=";
   };
 
   postPatch = ''
