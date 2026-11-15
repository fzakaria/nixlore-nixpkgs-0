From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxc-rs: 0.4.8 -> 0.4.9
Date: Sun, 15 Nov 2026 02:01:22 +0000
Message-ID: <588433.patch.18f3a33163be@nixpkgs.nixlore.dev>
In-Reply-To: <588433@nixpkgs.nixlore.dev>
References: <588433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588433/commits/18f3a33163bee0ea5fd306f5672deab58b991f11
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thrive-spectrexq/nxc-rs/compare/v0.4.8...v0.4.9

Changelog: https://github.com/thrive-spectrexq/nxc-rs/blob/refs/tags/v0.4.9/CHANGELOG.md
---
 pkgs/by-name/nx/nxc-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nx/nxc-rs/package.nix b/pkgs/by-name/nx/nxc-rs/package.nix
index 7d61262db336..647d9a50dd28 100644
--- a/pkgs/by-name/nx/nxc-rs/package.nix
+++ b/pkgs/by-name/nx/nxc-rs/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nxc-rs";
-  version = "0.4.8";
+  version = "0.4.9";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "thrive-spectrexq";
     repo = "nxc-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h0OUv5CrGomXv9Yf4MkSFCOOl4YZ0Yy62mTkrqNUa8c=";
+    hash = "sha256-/k+o8G2sMGJbf8lHET3jjwg9KVfEoKDKHD7zY2Hc4/s=";
   };
 
-  cargoHash = "sha256-HKQCs1feFE1stHf3fiNAu8eZLd1WcWw6GnnbrDv+al4=";
+  cargoHash = "sha256-A2ex+4xuT/CcIZfsyad3RLmmiuwKzDvUkZIfmGgQHKY=";
 
   nativeBuildInputs = [
     krb5
