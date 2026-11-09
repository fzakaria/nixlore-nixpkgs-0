From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient: use system aws-lc
Date: Mon, 09 Nov 2026 00:32:59 +0000
Message-ID: <585194.patch.bc416d63b719@nixpkgs.nixlore.dev>
In-Reply-To: <585194@nixpkgs.nixlore.dev>
References: <585194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585194/commits/bc416d63b7198c1db5e2b812c8ca4332cc71d210
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index 92aeb6240872..024d86400614 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   callPackage,
   fetchFromGitHub,
   gitMinimal,
@@ -44,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     finalAttrs.passthru.nix
+    aws-lc
     gitMinimal
     libgit2
     libssh2
