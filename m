From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-resume: 2.14.3 -> 2.14.5
Date: Wed, 25 Nov 2026 12:40:24 +0000
Message-ID: <593037.patch.c8703fd06810@nixpkgs.nixlore.dev>
In-Reply-To: <593037@nixpkgs.nixlore.dev>
References: <593037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593037/commits/c8703fd068105965aacfa3c4435f3da186a675b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-resume/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fast-resume/package.nix b/pkgs/by-name/fa/fast-resume/package.nix
index 37f4d6091548..843cf3081f69 100644
--- a/pkgs/by-name/fa/fast-resume/package.nix
+++ b/pkgs/by-name/fa/fast-resume/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fast-resume";
-  version = "2.14.3";
+  version = "2.14.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "angristan";
     repo = "fast-resume";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ptLdVz27CyLZ2sebE3bnhKvIdbBbpEdr5fHqY7HNw34=";
+    hash = "sha256-aBHsc6N/+SRmB4r8L6FD5ld6Q6pVpm1IjTq21C8Ch4U=";
   };
 
-  cargoHash = "sha256-zEK3dmgzx7GO77vAZfE6WTVR43iCohpC4maMXl8uKKs=";
+  cargoHash = "sha256-3uxdr6vzcRIg4nL0dil1GBo0MCIzcD3rDSyQUuER/2w=";
 
   nativeBuildInputs = [
     pkg-config
