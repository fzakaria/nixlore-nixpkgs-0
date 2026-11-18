From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerfile-pin: 1.5.0 -> 1.7.0
Date: Wed, 18 Nov 2026 23:23:50 +0000
Message-ID: <590148.patch.aa31f72f3961@nixpkgs.nixlore.dev>
In-Reply-To: <590148@nixpkgs.nixlore.dev>
References: <590148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590148/commits/aa31f72f3961c3858e986634a2f2460b3a1d1c0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockerfile-pin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dockerfile-pin/package.nix b/pkgs/by-name/do/dockerfile-pin/package.nix
index 1f2adb1b0061..9888e9743b0c 100644
--- a/pkgs/by-name/do/dockerfile-pin/package.nix
+++ b/pkgs/by-name/do/dockerfile-pin/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dockerfile-pin";
-  version = "1.5.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "azu";
     repo = "dockerfile-pin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iryIIYt1sNa9FYk7myrt/vylp9sMG1riqyYNzAytME4=";
+    hash = "sha256-kpUAPN7R/X5jo4iK0c5yHCXhPw/94O54XPSScVNIlk4=";
   };
 
   vendorHash = "sha256-CgMFIYoM+nWiZ5NXtTlXHhrjzVYxoVg0YVpQq3LLrjI=";
