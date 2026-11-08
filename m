From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomacs: 3.23.3 -> 3.23.5
Date: Sun, 08 Nov 2026 02:03:12 +0000
Message-ID: <584794.patch.16ec45ee4551@nixpkgs.nixlore.dev>
In-Reply-To: <584794@nixpkgs.nixlore.dev>
References: <584794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584794/commits/16ec45ee45517807a9c728b36d46687605b59223
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomacs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nomacs/package.nix b/pkgs/by-name/no/nomacs/package.nix
index 2eeee223b11d..76871b0e9013 100644
--- a/pkgs/by-name/no/nomacs/package.nix
+++ b/pkgs/by-name/no/nomacs/package.nix
@@ -14,8 +14,8 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nomacs";
-  version = "3.23.3";
-  hash = "sha256-Liv09fgwQs6c0mA/35I+fAQV32SrG4gnFTewftfn/h8=";
+  version = "3.23.5";
+  hash = "sha256-pxeUv/9GVQkZn4L33f9aG/Eri3eEbk0boAEzL3djphM=";
 
   src = fetchFromGitHub {
     owner = "nomacs";
