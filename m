From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bbox: fix linter errors
Date: Fri, 02 Oct 2026 22:00:07 +0000
Message-ID: <569598.patch.c002733e88d1@nixpkgs.nixlore.dev>
In-Reply-To: <569598@nixpkgs.nixlore.dev>
References: <569598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569598/commits/c002733e88d10dddbd61a0fe9dc8fbe30265c22c
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbox/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bb/bbox/package.nix b/pkgs/by-name/bb/bbox/package.nix
index b7979c13c214..b748d2a71eef 100644
--- a/pkgs/by-name/bb/bbox/package.nix
+++ b/pkgs/by-name/bb/bbox/package.nix
@@ -20,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-FmY9Hqwv9lWjdEMe4JZM/nw8BaeZ+4eK+nibOUwcE+8=";
   };
 
+  __structuredAttrs = true;
+
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
