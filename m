From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ab-av1: 0.11.7 -> 0.12.0
Date: Sat, 21 Nov 2026 00:50:39 +0000
Message-ID: <591105.patch.b3482807a397@nixpkgs.nixlore.dev>
In-Reply-To: <591105@nixpkgs.nixlore.dev>
References: <591105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591105/commits/b3482807a39725e11f21dac4afe1f75f067063ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/ab-av1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ab/ab-av1/package.nix b/pkgs/by-name/ab/ab-av1/package.nix
index d0a8e32e0a34..3e7e92018909 100644
--- a/pkgs/by-name/ab/ab-av1/package.nix
+++ b/pkgs/by-name/ab/ab-av1/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ab-av1";
-  version = "0.11.7";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "alexheretic";
     repo = "ab-av1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A28si8NepQYD+OCqSYFxOQJWLI1PF8VXojSsfkrCCgY=";
+    hash = "sha256-zEZltx6epUrrvErqyc6KQvx9cjyI0Dbw4xxr/I9bYdc=";
   };
 
-  cargoHash = "sha256-gvXXbRoqqMygme5zpdy2dY0zWVno2x/zulgfwHsCh2g=";
+  cargoHash = "sha256-2IRYTpnUys7lzCBIhKfT0viyiV5vJ0UKn7U/EHjPmZo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
