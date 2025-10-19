From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 143.0.4-1 -> 144.0-1
Date: Sun, 19 Oct 2025 01:17:43 +0000
Message-ID: <453391.patch.0b61cf2694ea@nixpkgs.nixlore.dev>
In-Reply-To: <453391@nixpkgs.nixlore.dev>
References: <453391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453391/commits/0b61cf2694ea03dfd09fb3baf62eeee5a3ea52b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 1bd8a3242013..9a791cb0a3f4 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -37,7 +37,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "143.0.4-1";
+  version = "144.0-1";
 in
 
 stdenv.mkDerivation {
@@ -47,9 +47,9 @@ stdenv.mkDerivation {
     url = "https://gitlab.com/api/v4/projects/44042130/packages/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        i686-linux = "sha256-GKdnsh7nkXlZh8QYBUhmB003IqfPI1+KxogZCxmyiUY=";
-        x86_64-linux = "sha256-1ZwXfE13K8X/fhBs0ibFaM7A/bRDNbU4hpEGdZIjIRk=";
-        aarch64-linux = "sha256-ICxN/7gqFlqH910DTo+cbrM1AoioY2Jbp2U8AfNxGUg=";
+        i686-linux = "sha256-hvgcbz6KiGd8pTlL+Vuet6IOMvHKi87pJB+KWULVcMU=";
+        x86_64-linux = "sha256-WBz7x69OrNZh6cJH5eTjtT1uAHjQ9mTZKNRjIMrjk1c=";
+        aarch64-linux = "sha256-jld0URWaxxP92ZVqFt3PtJA9iGx1nGnNSFVi0ezPLyA=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
