From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capnproto-rust: 0.27.0 -> 0.28.1
Date: Fri, 27 Nov 2026 08:14:21 +0000
Message-ID: <594010.patch.d85abd3f76c8@nixpkgs.nixlore.dev>
In-Reply-To: <594010@nixpkgs.nixlore.dev>
References: <594010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594010/commits/d85abd3f76c8f115802becc9e520cffc3f538e26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capnproto-rust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/capnproto-rust/package.nix b/pkgs/by-name/ca/capnproto-rust/package.nix
index c3ac834fc2d0..fa7a9e562e22 100644
--- a/pkgs/by-name/ca/capnproto-rust/package.nix
+++ b/pkgs/by-name/ca/capnproto-rust/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "capnproto-rust";
-  version = "0.27.0";
+  version = "0.28.1";
 
   src = fetchCrate {
     crateName = "capnpc";
     inherit (finalAttrs) version;
-    hash = "sha256-lFMezKqz29LvujoC18OPOYKzvPVZHYXmFLVFyveQ5P0=";
+    hash = "sha256-ODqjoipyacdrI/4HiHUEskjpbV/HiiMVq/Kf6GbANdo=";
   };
 
-  cargoHash = "sha256-BuuH+7JB8shgDltpUlSNZUwvScErmezrYMLRyHF9swY=";
+  cargoHash = "sha256-fzCwQL9M/jQe5nm4488w+4RyOA7575xQ5mEgvlufQKI=";
 
   postInstall = ''
     mkdir -p $out/include/capnp
