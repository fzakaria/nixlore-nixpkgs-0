From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] saunafs: 5.1.2 -> 5.3.0
Date: Mon, 13 Oct 2025 21:15:01 +0000
Message-ID: <451796.patch.ce56e5044533@nixpkgs.nixlore.dev>
In-Reply-To: <451796@nixpkgs.nixlore.dev>
References: <451796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451796/commits/ce56e50445339087ab04d2c71b6f185ca5a48603
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saunafs/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
index 6137211a8f8a..3635e4a13766 100644
--- a/pkgs/by-name/sa/saunafs/package.nix
+++ b/pkgs/by-name/sa/saunafs/package.nix
@@ -18,17 +18,18 @@
   judy,
   prometheus-cpp,
   libz,
+  gtest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "saunafs";
-  version = "5.1.2";
+  version = "5.3.0";
 
   src = fetchFromGitHub {
     owner = "leil-io";
     repo = "saunafs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-56PlUeXHqNhKYokKWqLCeaP3FZBdefhQFQQoP8YytQQ=";
+    hash = "sha256-pT12m50q6unqx9IzRHRs8WE7ygVJW8bi0IKUHu8bGCs=";
   };
 
   patches = [
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     judy
     prometheus-cpp
     libz
+    gtest
   ];
 
   cmakeFlags = [
