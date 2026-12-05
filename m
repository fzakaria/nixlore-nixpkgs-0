From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koffan: 2.17.0 -> 2.18.1
Date: Sat, 05 Dec 2026 05:28:16 +0000
Message-ID: <597808.patch.1e0da9efab55@nixpkgs.nixlore.dev>
In-Reply-To: <597808@nixpkgs.nixlore.dev>
References: <597808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597808/commits/1e0da9efab55220ccdfa6bfcfe1859dd67df4fee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koffan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koffan/package.nix b/pkgs/by-name/ko/koffan/package.nix
index 1c2d64569d9c..41ef5df90e4a 100644
--- a/pkgs/by-name/ko/koffan/package.nix
+++ b/pkgs/by-name/ko/koffan/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "koffan";
-  version = "2.17.0";
+  version = "2.18.1";
 
   src = fetchFromGitHub {
     owner = "PanSalut";
     repo = "Koffan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9+SrTmWQMcTHTjmsLDQ4F1grRwX7I3IIw4mhyph2kqE=";
+    hash = "sha256-Al0M+IbV7+TNuXu4BgW53VNgp/6OYMkIibN8TskY5k0=";
   };
 
   vendorHash = "sha256-Phs9xPBfCbkMAXHTJNHy4F7xRGxrWNmJ9h9SfczoCNQ=";
