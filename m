From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c3c: 0.8.6 -> 0.8.7
Date: Fri, 11 Dec 2026 02:17:14 +0000
Message-ID: <600591.patch.ece8902ba580@nixpkgs.nixlore.dev>
In-Reply-To: <600591@nixpkgs.nixlore.dev>
References: <600591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600591/commits/ece8902ba580a912b5027b77d2cfcb002b01293c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
index 9db752e4d401..a76070b6468b 100644
--- a/pkgs/by-name/c3/c3c/package.nix
+++ b/pkgs/by-name/c3/c3c/package.nix
@@ -19,13 +19,13 @@ in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   pname = "c3c${optionalString debug "-debug"}";
-  version = "0.8.6";
+  version = "0.8.7";
 
   src = fetchFromGitHub {
     owner = "c3lang";
     repo = "c3c";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Y0YvQqyffPv3gmFKL2SzJdpUcvuETtUH2GUYcxq8Rw=";
+    hash = "sha256-20YS9AWfrqSvWpmZ8i8FOvoLolYwbfDcae2LbJsVwSM=";
   };
 
   cmakeBuildType = if debug then "Debug" else "Release";
