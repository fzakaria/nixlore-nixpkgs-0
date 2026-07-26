From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig-zlint: 0.9.0 -> 0.9.1
Date: Sun, 26 Jul 2026 18:30:16 +0000
Message-ID: <546025.patch.27985deda551@nixpkgs.nixlore.dev>
In-Reply-To: <546025@nixpkgs.nixlore.dev>
References: <546025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546025/commits/27985deda55164d3d01c56fe90d85eee0d9fbd52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zig-zlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zig-zlint/package.nix b/pkgs/by-name/zi/zig-zlint/package.nix
index 568027eb7bb0..9207c0e48a33 100644
--- a/pkgs/by-name/zi/zig-zlint/package.nix
+++ b/pkgs/by-name/zi/zig-zlint/package.nix
@@ -12,14 +12,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zig-zlint";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     name = "zlint"; # tests expect this
     owner = "DonIsaac";
     repo = "zlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z5HYJbt4VAOI/o9TqFdZ4Q1BhgIin/NR29gFIZCX/i0=";
+    hash = "sha256-EUTShGGp1M4ZckLgQJSXzGJQqFMx2r4zwt+mkRIPzPE=";
   };
 
   nativeBuildInputs = [
