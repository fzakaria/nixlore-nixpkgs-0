From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sogo: 5.12.12 -> 5.12.13
Date: Sat, 07 Nov 2026 12:48:43 +0000
Message-ID: <584465.patch.4202d240e3b2@nixpkgs.nixlore.dev>
In-Reply-To: <584465@nixpkgs.nixlore.dev>
References: <584465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584465/commits/4202d240e3b21979e6e6fbab13163a4f100d6d50
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 133fa06598db000dc033922d0588b68e2c383c2b)
---
 pkgs/by-name/so/sogo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sogo/package.nix b/pkgs/by-name/so/sogo/package.nix
index 53a44b6f476d..86cbe258884e 100644
--- a/pkgs/by-name/so/sogo/package.nix
+++ b/pkgs/by-name/so/sogo/package.nix
@@ -25,14 +25,14 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sogo";
-  version = "5.12.12";
+  version = "5.12.13";
 
   # always update the sope package as well, when updating sogo
   src = fetchFromGitHub {
     owner = "Alinto";
     repo = "sogo";
     rev = "SOGo-${version}";
-    hash = "sha256-RsDjHRxfjBP4YCl8sVK/nJlio7N3tY8V9nwTRAFrCg8=";
+    hash = "sha256-AhJv9VyuJhLHatNhD3wfzpaaDmdM0MHVda1n7NQImBM=";
   };
 
   nativeBuildInputs = [
