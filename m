From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-lts: 6.0.6-unstable-2026-03-27 -> 6.0.6
Date: Mon, 26 Jan 2026 15:18:12 +0000
Message-ID: <484049.patch.70be17526803@nixpkgs.nixlore.dev>
In-Reply-To: <484049@nixpkgs.nixlore.dev>
References: <484049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484049/commits/70be1752680308f03545f80efe49704765ab030f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus/lts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index 4b9ece2bc59e..d9d543e91c52 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
   hash = "sha256-DgPSH5t1Zx2X9T8dbpz54M5nXNcCJbdfcq9AEd8kmYo=";
-  version = "6.0.6-unstable-2026-03-27";
+  version = "6.0.6";
   vendorHash = "sha256-bVJwg9VaiSgfpKo+e2oMsYgmaKk42dktq0pahcfbjp0=";
-  rev = "d0f2c86fcb4a7d38343807c83ea3541bb4661e1e";
+  rev = "v6.0.6";
   patches = [
     # qemu 9.1 compat, remove when added to LTS
     ./572afb06f66f83ca95efa1b9386fceeaa1c9e11b.patch
