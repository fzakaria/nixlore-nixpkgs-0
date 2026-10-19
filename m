From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goperf: 0-unstable-2026-09-08 -> 0-unstable-2026-10-09
Date: Mon, 19 Oct 2026 00:17:39 +0000
Message-ID: <575804.patch.74169bc5ff40@nixpkgs.nixlore.dev>
In-Reply-To: <575804@nixpkgs.nixlore.dev>
References: <575804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575804/commits/74169bc5ff404d39ad2aa2d9c1d19b871674d6ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goperf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goperf/package.nix b/pkgs/by-name/go/goperf/package.nix
index 055e2bad1b54..2c1081e40fad 100644
--- a/pkgs/by-name/go/goperf/package.nix
+++ b/pkgs/by-name/go/goperf/package.nix
@@ -9,15 +9,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "goperf";
-  version = "0-unstable-2026-09-08";
+  version = "0-unstable-2026-10-09";
 
   src = fetchgit {
     url = "https://go.googlesource.com/perf";
-    rev = "22c9c6c9d4da6248aedbc79f02ecedcd59f8f5f2";
-    hash = "sha256-RSiI5I92l9bMWxTbHNKhcti4OKj8kD9yFxeHaWQJiFU=";
+    rev = "be2c69fb417e05de5fec05c732911f4c5f172606";
+    hash = "sha256-Ura+yZPbWLQDB/R+OTSrUpKZtEjDvpitdpabKgDSm2M=";
   };
 
-  vendorHash = "sha256-9y6O/R2fOPYAGjlIZ2lcO1TNiZPj6My3EoPRiiFZu3U=";
+  vendorHash = "sha256-caW4rox/r2eq0HxACaAsuDLAeGIKUiLgKtJol8OXzDE=";
 
   passthru.updateScript = writeShellScript "update-goperf" ''
     export UPDATE_NIX_ATTR_PATH=goperf
