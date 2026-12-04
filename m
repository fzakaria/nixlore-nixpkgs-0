From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impacket-rs: 0.7.0 -> 0.7.2
Date: Fri, 04 Dec 2026 16:18:39 +0000
Message-ID: <597550.patch.6b7d838c7e21@nixpkgs.nixlore.dev>
In-Reply-To: <597550@nixpkgs.nixlore.dev>
References: <597550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597550/commits/6b7d838c7e21bc02c11d60480aa978ed392962f3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nestho/impacket-rs/compare/v0.7.0...v0.7.2

Changelog: https://github.com/nestho/impacket-rs/blob/refs/tags/v0.7.2/CHANGELOG.md
---
 pkgs/by-name/im/impacket-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impacket-rs/package.nix b/pkgs/by-name/im/impacket-rs/package.nix
index b2b3f70dc7f2..224ba853fca0 100644
--- a/pkgs/by-name/im/impacket-rs/package.nix
+++ b/pkgs/by-name/im/impacket-rs/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impacket-rs";
-  version = "0.7.0";
+  version = "0.7.2";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nestho";
     repo = "impacket-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b3pC/mT6JXcNdDsq4THSfBgEpXKWqYkDYZtuwKNE6m8=";
+    hash = "sha256-U/4KkjgBSVcBTIo0CpUOvpiUtYDUItse/3Bp+8EXbuw=";
   };
 
-  cargoHash = "sha256-gMfu79EkgL0RvdgHRZ7RyFUOaxn9DcdKVlTX6gE2PTc=";
+  cargoHash = "sha256-D1b+wPVAQlRwK9QLKPz5770d47GBQJGh/ihubGOlHCY=";
 
   passthru.updateScript = nix-update-script { };
 
