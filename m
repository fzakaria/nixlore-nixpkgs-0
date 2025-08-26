From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-binutils: add newAM to maintainers
Date: Tue, 26 Aug 2025 19:33:44 +0000
Message-ID: <437238.patch.2712a155cb9c@nixpkgs.nixlore.dev>
In-Reply-To: <437238@nixpkgs.nixlore.dev>
References: <437238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437238/commits/2712a155cb9c10de2606f4249afe40bb72cf5097
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-binutils/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-binutils/package.nix b/pkgs/by-name/ca/cargo-binutils/package.nix
index 98f18898b19a..719e24e2f5ed 100644
--- a/pkgs/by-name/ca/cargo-binutils/package.nix
+++ b/pkgs/by-name/ca/cargo-binutils/package.nix
@@ -29,6 +29,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       stupremee
       matthiasbeyer
+      newam
     ];
   };
 }
