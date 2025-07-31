From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.5-unstable-2025-07-22 -> 11.5-unstable-2025-07-31
Date: Thu, 31 Jul 2025 13:48:59 +0000
Message-ID: <429853.patch.4ca611646ed7@nixpkgs.nixlore.dev>
In-Reply-To: <429853@nixpkgs.nixlore.dev>
References: <429853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429853/commits/4ca611646ed76b5f75be1d7c94e2a6ef7931fa5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index a47d6d75521a..b5b079b9bd46 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.5-unstable-2025-07-22";
+  version = "11.5-unstable-2025-07-31";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "03939f855e15f84f9113a92271cdfa0a09b28a67";
-    hash = "sha256-n6Uattns9TxXRi1lz/adexa13nlYXSp0usTT9uZ47JY=";
+    rev = "71e547b1a210d1ff06daeb4dee5247cd949d0178";
+    hash = "sha256-gMZCmpGPSgM73PRbRY5BgyaTeRnojduNnZntvr75jzw=";
   };
 
   buildInputs = [
