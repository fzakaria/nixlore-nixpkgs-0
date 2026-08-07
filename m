From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbgpd: 9.1 -> 9.2
Date: Fri, 07 Aug 2026 12:40:13 +0000
Message-ID: <550162.patch.e9a0d9d737b9@nixpkgs.nixlore.dev>
In-Reply-To: <550162@nixpkgs.nixlore.dev>
References: <550162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550162/commits/e9a0d9d737b91c7114c7db541c1862d0c9b18371
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbgpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openbgpd/package.nix b/pkgs/by-name/op/openbgpd/package.nix
index 959e82d79c53..37d71660ee1e 100644
--- a/pkgs/by-name/op/openbgpd/package.nix
+++ b/pkgs/by-name/op/openbgpd/package.nix
@@ -9,11 +9,11 @@
 # that the entire compilation is more tested using clang from an upstream POV.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "openbgpd";
-  version = "9.1";
+  version = "9.2";
 
   src = fetchurl {
     url = "mirror://openbsd/OpenBGPD/openbgpd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-GUUYWBGdRplN/4zyfQYzMpzULyi6Oou1pfz0Zexem8M=";
+    hash = "sha256-TiGrX0eO/ImGQJZqkRXZtr5C+r4RTqYA3Jwiz04PA6o=";
   };
 
   buildInputs = [
