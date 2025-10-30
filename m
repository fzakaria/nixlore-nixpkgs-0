From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redu: disable nightly
Date: Thu, 30 Oct 2025 16:56:52 +0000
Message-ID: <457041.patch.8cad8c58059f@nixpkgs.nixlore.dev>
In-Reply-To: <457041@nixpkgs.nixlore.dev>
References: <457041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457041/commits/8cad8c58059f7855eb65971854447891e6884bff
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed since 0.2.13 release
---
 pkgs/by-name/re/redu/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/re/redu/package.nix b/pkgs/by-name/re/redu/package.nix
index fc117ebaa136..6d27b9b7a05a 100644
--- a/pkgs/by-name/re/redu/package.nix
+++ b/pkgs/by-name/re/redu/package.nix
@@ -18,8 +18,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ZUA9zmWzPvyFmqQFW3ShnQRqG3TODN7K8Ex1jrOZxd0=";
 
-  env.RUSTC_BOOTSTRAP = 1;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
