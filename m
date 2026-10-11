From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ivpn: 3.15.15 -> 3.16.1
Date: Sun, 11 Oct 2026 16:52:30 +0000
Message-ID: <572885.patch.f08bfb7ebb26@nixpkgs.nixlore.dev>
In-Reply-To: <572885@nixpkgs.nixlore.dev>
References: <572885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572885/commits/f08bfb7ebb266f88bf1ed4cb6f2ff3cc7cbc817f
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ivpn/desktop-app/compare/v3.15.15...v3.16.1

Changelog: https://github.com/ivpn/desktop-app/releases/tag/v3.16.1
---
 pkgs/by-name/iv/ivpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn/package.nix b/pkgs/by-name/iv/ivpn/package.nix
index 2a82ecc0e237..667d802bd243 100644
--- a/pkgs/by-name/iv/ivpn/package.nix
+++ b/pkgs/by-name/iv/ivpn/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ivpn";
-  version = "3.15.15";
+  version = "3.16.1";
 
   buildInputs = [ wirelesstools ];
 
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CQOmVVTegOZVwWjGzSek6BehdJCQ5ddOR6M9seWqZRw=";
+    hash = "sha256-sbi4B9gNzgipsqgTxbPrZRNjB5ulwp0gmCwjYyyYj6o=";
   };
 
   __structuredAttrs = true;
