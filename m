From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig-zlint: 0.7.6 -> 0.7.8
Date: Wed, 16 Jul 2025 02:47:06 +0000
Message-ID: <425658.patch.8e5883f816a7@nixpkgs.nixlore.dev>
In-Reply-To: <425658@nixpkgs.nixlore.dev>
References: <425658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425658/commits/8e5883f816a7db303182854072a5d14175a52c92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zig-zlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zig-zlint/package.nix b/pkgs/by-name/zi/zig-zlint/package.nix
index 19a689ba6374..d255254bdd41 100644
--- a/pkgs/by-name/zi/zig-zlint/package.nix
+++ b/pkgs/by-name/zi/zig-zlint/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zig-zlint";
-  version = "0.7.6";
+  version = "0.7.8";
 
   src = fetchFromGitHub {
     name = "zlint"; # tests expect this
     owner = "DonIsaac";
     repo = "zlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S0FhugmrNHCEpIWX7oL1vZ8heikpo/mok7ciTgSdOpg=";
+    hash = "sha256-vacpJ3R9uB+rAM7pmLNDx7WThjzN9Fs8k0VbC9XYWak=";
   };
 
   nativeBuildInputs = [
