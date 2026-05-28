From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picoshare: 1.5.1 -> 1.5.2
Date: Thu, 28 May 2026 21:42:22 +0000
Message-ID: <525362.patch.0a5c99add2bd@nixpkgs.nixlore.dev>
In-Reply-To: <525362@nixpkgs.nixlore.dev>
References: <525362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525362/commits/0a5c99add2bd65dc83e500571fb4e3e715671e83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 36f8a3d976108fe5451fcba677771a5cd28af270)
---
 pkgs/by-name/pi/picoshare/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picoshare/package.nix b/pkgs/by-name/pi/picoshare/package.nix
index b0663e81cf87..4edb8bc9cbfe 100644
--- a/pkgs/by-name/pi/picoshare/package.nix
+++ b/pkgs/by-name/pi/picoshare/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "picoshare";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "mtlynch";
     repo = "picoshare";
     tag = finalAttrs.version;
-    hash = "sha256-8mgrwnY0Y1CggAtc7BrAqC32+Wu82FQNhoK0ijM1RKw=";
+    hash = "sha256-iKLO0m9zPYGQB3aJxyYCs9sHSheihnKn8QWec4D+a4g=";
   };
 
-  vendorHash = "sha256-Wf0qKs/9XKnO2nx2KmTGPdqI0iFih30AGvOi94RPEjw=";
+  vendorHash = "sha256-X2vrEhgEnKKNXRyLCtT+wBbunFHgkcyWZh6DMpQieQ0=";
 
   ldflags = [
     # make sure build time is always set to 0 to make the build reproducible
