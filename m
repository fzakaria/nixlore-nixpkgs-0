From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncstorage-rs: 0.21.1-unstable-2026-01-26 -> 0.23.3
Date: Thu, 29 Jan 2026 01:23:26 +0000
Message-ID: <484932.patch.5e772c6757d0@nixpkgs.nixlore.dev>
In-Reply-To: <484932@nixpkgs.nixlore.dev>
References: <484932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484932/commits/5e772c6757d00a492e72d9e9dc3649bc80426dea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index ae0684f2a674..7cd89c57d27a 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -23,7 +23,7 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syncstorage-rs";
-  version = "0.21.1-unstable-2026-01-26";
+  version = "0.23.3";
 
   src = fetchFromGitHub {
     owner = "mozilla-services";
