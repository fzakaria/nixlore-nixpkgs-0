From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: 2026.8.2115.0 -> 2026.9.3927.0
Date: Thu, 10 Dec 2026 15:45:09 +0000
Message-ID: <600383.patch.f8ac0d03beaf@nixpkgs.nixlore.dev>
In-Reply-To: <600383@nixpkgs.nixlore.dev>
References: <600383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600383/commits/f8ac0d03beaffd293288311425ba92012e8ae49b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index d103ff4ff30f..0832d1337806 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -27,21 +27,21 @@
 }:
 
 let
-  version = "2026.8.2115.0";
+  version = "2026.9.3927.0";
   sources = {
     x86_64-linux = fetchurl {
       name = "cloudflare-warp_${version}_amd64.deb";
       url = "https://downloads.cloudflareclient.com/v1/download/noble-intel/version/${version}";
-      hash = "sha256-AgkQeGDDxoUamrj9A2kBIaPeoxmbCE+Bl2IAcsZxzWg=";
+      hash = "sha256-G9Hb0wtbWboX3VEjQO5KJJ1Oo3BJHvsbIl2rQ7Ew/2M=";
     };
     aarch64-linux = fetchurl {
       name = "cloudflare-warp_${version}_arm64.deb";
       url = "https://downloads.cloudflareclient.com/v1/download/noble-arm/version/${version}";
-      hash = "sha256-5UiONZYdZpieag9ZGnTUgTbCP0UNyn020tVCa2Op7uI=";
+      hash = "sha256-YIhZiFvLJ9kkuKJaxrCryExIH8GJzHHwxJL8BtmNzF0=";
     };
     aarch64-darwin = fetchurl {
       url = "https://downloads.cloudflareclient.com/v1/download/macos/version/${version}";
-      hash = "sha256-G4HFEumsH6KMY/KP8DHSJExqI/2MjVAPrhTziTj66l0=";
+      hash = "sha256-blo7AL5EfVz2TETKln/MUiY44HQF842GgUw56wBW4C0=";
     };
   };
 in
