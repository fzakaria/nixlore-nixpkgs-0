From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined.nix: follow rename of `nixpkgs.tested` job
Date: Sat, 14 Nov 2026 17:06:30 +0000
Message-ID: <588276.patch.c7287e8a52a0@nixpkgs.nixlore.dev>
In-Reply-To: <588276@nixpkgs.nixlore.dev>
References: <588276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588276/commits/c7287e8a52a0877d8a52957640ace5fd1a1dbe32
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 9b548b87fcdc..601d86607de0 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -195,7 +195,7 @@ rec {
         (onSystems [ "x86_64-linux" ] "nixpkgs.mesa_i686") # i686 sanity check + useful
         [
           # Include all release-critical jobs from nixpkgs-unstable channel
-          "nixpkgs.unstable"
+          "nixpkgs.tested"
           "nixpkgs.tarball"
           "nixpkgs.release-checks"
         ]
