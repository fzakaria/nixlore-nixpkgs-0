From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upki: 1.0.2 -> 1.0.3
Date: Fri, 13 Nov 2026 17:10:51 +0000
Message-ID: <587766.patch.b6e12fa84dad@nixpkgs.nixlore.dev>
In-Reply-To: <587766@nixpkgs.nixlore.dev>
References: <587766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587766/commits/b6e12fa84dadb887054ca92c2405371becc80c85
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates upki from 1.0.2 to 1.0.3, the latest available release.
See the upstream release notes for more information:
  https://github.com/rustls/upki/releases/tag/v1.0.3
---
 pkgs/by-name/up/upki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
index e5d473c899e3..69d989c4a111 100644
--- a/pkgs/by-name/up/upki/package.nix
+++ b/pkgs/by-name/up/upki/package.nix
@@ -18,17 +18,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "upki";
-  version = "1.0.2";
+  version = "1.0.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustls";
     repo = "upki";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H21Z9gYBe6FzsOsNrNNZ+CZu1FImD0SdeQ79S1FUm4E=";
+    hash = "sha256-aHZY4RmvlxspaepkT2hwOmi4BGk6aVfbaDDGBE4OhxM=";
   };
 
-  cargoHash = "sha256-MfrWIY9Ne6HN85zJK4wN9xC8g2iPYlX5uy83ihdcpLI=";
+  cargoHash = "sha256-ZtrJ1JdOYXKgx5gk6DtIW/L7ik+AFnL22UGaPSl/IrQ=";
 
   cargoBuildFlags = [
     "--package=upki-cli"
