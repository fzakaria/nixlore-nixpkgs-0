From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capnproto-rust: 0.28.1 -> 0.28.3
Date: Mon, 07 Dec 2026 09:21:43 +0000
Message-ID: <598672.patch.9c59850fead5@nixpkgs.nixlore.dev>
In-Reply-To: <598672@nixpkgs.nixlore.dev>
References: <598672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598672/commits/9c59850fead517bd49109a8ce946f6ebbc62abf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capnproto-rust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/capnproto-rust/package.nix b/pkgs/by-name/ca/capnproto-rust/package.nix
index fa7a9e562e22..600fca2a362c 100644
--- a/pkgs/by-name/ca/capnproto-rust/package.nix
+++ b/pkgs/by-name/ca/capnproto-rust/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "capnproto-rust";
-  version = "0.28.1";
+  version = "0.28.3";
 
   src = fetchCrate {
     crateName = "capnpc";
     inherit (finalAttrs) version;
-    hash = "sha256-ODqjoipyacdrI/4HiHUEskjpbV/HiiMVq/Kf6GbANdo=";
+    hash = "sha256-vFpG/jWaXIBkmTa3UMVdcgoqB+FcwGi7CBpMJaQyDdo=";
   };
 
-  cargoHash = "sha256-fzCwQL9M/jQe5nm4488w+4RyOA7575xQ5mEgvlufQKI=";
+  cargoHash = "sha256-ZqaafRYXz0hAS5xEaRTRWTFfdlfkhRQcCMINBBLh+Ks=";
 
   postInstall = ''
     mkdir -p $out/include/capnp
