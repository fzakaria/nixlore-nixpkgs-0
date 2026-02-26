From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] janet: 1.39.1 -> 1.40.1
Date: Thu, 26 Feb 2026 10:22:56 +0000
Message-ID: <494316.patch.bfddc8dc74b1@nixpkgs.nixlore.dev>
In-Reply-To: <494316@nixpkgs.nixlore.dev>
References: <494316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494316/commits/bfddc8dc74b1f22bdf29d0f92555ebcb1d48ecb1
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/janet-lang/janet/releases/tag/v1.40.0
         https://github.com/janet-lang/janet/releases/tag/v1.40.1
(cherry picked from commit ae21cbf3dac66214e10dff0bc38ea51354c0a65c)
---
 pkgs/development/interpreters/janet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index d3fce93c8832..97b2057f72d6 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "janet";
-  version = "1.39.1";
+  version = "1.40.1";
 
   src = fetchFromGitHub {
     owner = "janet-lang";
     repo = "janet";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Hd8DueT9f7vmK0QFJdRx7FgZ8BYh5prQyM++5Yb6tg4=";
+    hash = "sha256-BV5hVg85QgN8DXiMF2kA3IQNuvWjcsyciiuQP5+c+7c=";
   };
 
   postPatch = ''
