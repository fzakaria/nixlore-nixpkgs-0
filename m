From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] firefoxpwa-unwrapped: 2.20.0 -> 2.20.1
Date: Tue, 06 Oct 2026 02:50:23 +0000
Message-ID: <570721.patch.f37e8e43579e@nixpkgs.nixlore.dev>
In-Reply-To: <570721@nixpkgs.nixlore.dev>
References: <570721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570721/commits/f37e8e43579eac7ebfedcaaeb444bd3656882edf
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91847ca5b8e778bfb60b841e50355a5eb83d77a0)
---
 pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
index bfd0d4642622..3b375a3a7f70 100644
--- a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "firefoxpwa-unwrapped";
-  version = "2.20.0";
+  version = "2.20.1";
 
   src = fetchFromGitHub {
     owner = "filips123";
     repo = "PWAsForFirefox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Gbwfx/Gv21dvCEeS6HE1zHflD7xABRX3rAJdHWIsHU=";
+    hash = "sha256-kOtdGRW2DN0qQLrtvbsywBdGlM/1cboQGu2NM7cO8E8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/native";
