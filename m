From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] klassy: 6.5 -> 6.5.3
Date: Mon, 23 Feb 2026 16:34:46 +0000
Message-ID: <493388.patch.7f777d8ebba4@nixpkgs.nixlore.dev>
In-Reply-To: <493388@nixpkgs.nixlore.dev>
References: <493388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493388/commits/7f777d8ebba46e7d604146ff1eec0d707864eb0d
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klassy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
index 9dd723c02331..8a35056e55c5 100644
--- a/pkgs/by-name/kl/klassy/package.nix
+++ b/pkgs/by-name/kl/klassy/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "klassy";
-  version = "6.5";
+  version = "6.5.3";
 
   src = fetchFromGitHub {
     owner = "paulmcauley";
     repo = "klassy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zf+RO+GolA9Gnf1/izIG7jCSu8Qlo0d0kRc90llMRIc=";
+    hash = "sha256-2M1SGmYSEnZ1AlsOvhrM25oQi8mz/H8df4pzyFYybN8=";
   };
 
   nativeBuildInputs = [
