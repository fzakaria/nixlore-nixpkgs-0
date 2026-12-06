From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: 2.7.2 -> 2.7.3
Date: Sun, 06 Dec 2026 07:14:00 +0000
Message-ID: <598232.patch.1e5c8c52d485@nixpkgs.nixlore.dev>
In-Reply-To: <598232@nixpkgs.nixlore.dev>
References: <598232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598232/commits/1e5c8c52d4858f41519b810fcb5d4fc6d7df9a11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index 4f6cf03a9bcd..6e520628d0b5 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -18,16 +18,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "concord-tui";
-  version = "2.7.2";
+  version = "2.7.3";
 
   src = fetchFromGitHub {
     owner = "chojs23";
     repo = "concord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Igdhp1oatjrzEdPEubujNiFA1bUcWEJOOqa2Mrnwgts=";
+    hash = "sha256-L1XCh+JZlfXHpitbmLb2pVsKcIbBv0aj+7+l1WR6SA8=";
   };
 
-  cargoHash = "sha256-SoyT73pu8Fw+WipS3Yw9ZrD3mBaXhurJunafTu43NzI=";
+  cargoHash = "sha256-OmMzKBdmXdvRcU4PPsiyFL8dAYnxODZ+SIYWyaUV9Uc=";
 
   buildInputs = [
     zstd
