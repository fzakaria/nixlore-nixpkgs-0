From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfect_dark: 0-unstable-2026-03-14 -> 0-unstable-2026-03-23
Date: Tue, 24 Mar 2026 06:29:57 +0000
Message-ID: <502946.patch.6fe18a680e12@nixpkgs.nixlore.dev>
In-Reply-To: <502946@nixpkgs.nixlore.dev>
References: <502946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502946/commits/6fe18a680e12c8c1c259601d5f3a693b92b41421
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfect_dark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index ccd5837c2d00..4b96e6acf096 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -22,13 +22,13 @@ assert lib.assertOneOf "romID" romID roms;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "perfect_dark";
-  version = "0-unstable-2026-03-14";
+  version = "0-unstable-2026-03-23";
 
   src = fetchFromGitHub {
     owner = "fgsfdsfgs";
     repo = "perfect_dark";
-    rev = "11df50b3ad0f500eab21bd05eab48880b908946f";
-    hash = "sha256-lQO9CVeKBhstz2xz3F32+MOW+7WXQ2AbfDEAmdxRjCI=";
+    rev = "7c949ed9d7909547f4ccd98733fcc816b5493d5a";
+    hash = "sha256-1bJiiq3qr+l7bH24wP52Pz8enIy0oltiMWjjqP8glpw=";
 
     postFetch = ''
       pushd $out
