From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newdoc: 2.18.5 -> 2.18.6
Date: Tue, 24 Feb 2026 12:00:53 +0000
Message-ID: <493642.patch.0e070db62278@nixpkgs.nixlore.dev>
In-Reply-To: <493642@nixpkgs.nixlore.dev>
References: <493642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493642/commits/0e070db62278573a440b3e51c8b6222e9d7b2304
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newdoc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newdoc/package.nix b/pkgs/by-name/ne/newdoc/package.nix
index 8d6287da76b1..23697a014d02 100644
--- a/pkgs/by-name/ne/newdoc/package.nix
+++ b/pkgs/by-name/ne/newdoc/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "newdoc";
-  version = "2.18.5";
+  version = "2.18.6";
 
   src = fetchFromGitHub {
     owner = "redhat-documentation";
     repo = "newdoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oBPF2uN8YketMBmUTRwVLiQ4p1bA48j+9bTcfGTt+os=";
+    hash = "sha256-fd5B6xC/wKiaepHy5GsHeyqzghcnNCOT7GySfIEW8IM=";
   };
 
-  cargoHash = "sha256-9rpzmrSXqXs9JHi2eupqGUJKc8wWKxAWWoo8VtMauzg=";
+  cargoHash = "sha256-6VIC+OZifbIRWKtbG+MFLxhK8C2PM1pFr3MjF2hf6vs=";
 
   passthru.updateScript = nix-update-script { };
 
