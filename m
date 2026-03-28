From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] incus-lts: 6.0.6 -> 6.0.6-unstable-2026-03-27
Date: Sat, 28 Mar 2026 04:07:21 +0000
Message-ID: <504284.patch.93d29627d967@nixpkgs.nixlore.dev>
In-Reply-To: <504284@nixpkgs.nixlore.dev>
References: <504284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504284/commits/93d29627d96797720148eaec194e3c161a92ffd8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update from stable-6.0 branch to get security fixes

(cherry picked from commit 8dadac0d64de92a6782ea478df7a0e7e9e7ad8e1)
---
 pkgs/by-name/in/incus/lts.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index 010656a0c411..4b9ece2bc59e 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -1,7 +1,8 @@
 import ./generic.nix {
   hash = "sha256-DgPSH5t1Zx2X9T8dbpz54M5nXNcCJbdfcq9AEd8kmYo=";
-  version = "6.0.6";
+  version = "6.0.6-unstable-2026-03-27";
   vendorHash = "sha256-bVJwg9VaiSgfpKo+e2oMsYgmaKk42dktq0pahcfbjp0=";
+  rev = "d0f2c86fcb4a7d38343807c83ea3541bb4661e1e";
   patches = [
     # qemu 9.1 compat, remove when added to LTS
     ./572afb06f66f83ca95efa1b9386fceeaa1c9e11b.patch
