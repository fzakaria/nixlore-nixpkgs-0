From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] incus-lts: 6.0.4 -> 6.0.5
Date: Wed, 20 Aug 2025 22:09:58 +0000
Message-ID: <435415.patch.bd8683d8ebc3@nixpkgs.nixlore.dev>
In-Reply-To: <435415@nixpkgs.nixlore.dev>
References: <435415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435415/commits/bd8683d8ebc3b398e9efd7d8f2fd869dfe70556d
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lxc/incus/releases/tag/v6.0.5

https://discuss.linuxcontainers.org/t/incus-6-0-5-lts-has-been-released/24445
(cherry picked from commit fccd5e622c753e452e3abb4522e789cf7f2a3efd)
---
 pkgs/by-name/in/incus/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index f7e89ba71bf3..b051c64460c8 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  hash = "sha256-zwefzCmj4K1GJRbherOS28swLoGbHnUxbF9bmLOh738=";
-  version = "6.0.4";
-  vendorHash = "sha256-4of741V2ztxkyI2r5UVEL5ON/9kaDTygosLxyTw6ShQ=";
+  hash = "sha256-B29HLuw48j7/Er7p/sHen7ohbbACsAjzPr9Nn8eZNR0=";
+  version = "6.0.5";
+  vendorHash = "sha256-KOJqPvp+w7G505ZMJ1weRD2SATmfq1aeyCqmbJ6WMAY=";
   patches = [
     # qemu 9.1 compat, remove when added to LTS
     ./572afb06f66f83ca95efa1b9386fceeaa1c9e11b.patch
