From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] losange: 0.10.1 -> 0.10.2
Date: Thu, 16 Jul 2026 03:55:06 +0000
Message-ID: <542458.patch.173a569dbf2a@nixpkgs.nixlore.dev>
In-Reply-To: <542458@nixpkgs.nixlore.dev>
References: <542458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542458/commits/173a569dbf2a3ea2c865f59cd7c71347930f5405
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losange/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
index 6f50fabfc121..be9b2cee7f1a 100644
--- a/pkgs/by-name/lo/losange/package.nix
+++ b/pkgs/by-name/lo/losange/package.nix
@@ -21,7 +21,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "losange";
-  version = "0.10.1";
+  version = "0.10.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,10 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tymmesyde";
     repo = "losange";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mr54/vnaopLwG9lhFiZJGgxWH/VaGitROVEeV7GSyHM=";
+    hash = "sha256-GRWDtua4QaJP6Te/EUXu0YmUJYdYbMrdNxj0WiE/B7w=";
   };
 
-  cargoHash = "sha256-LJ8EpxEIN8wojSmQ+WVshYRxGFAC9sUk5tnh3I2J408=";
+  cargoHash = "sha256-e7ENEIEpnwdI50bQnlP9iV0vmsNOlfNaR0UJ6mHsi2g=";
 
   buildInputs = [
     mpv
