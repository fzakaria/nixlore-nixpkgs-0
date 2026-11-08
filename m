From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squawk: 2.70.0 -> 2.72.0
Date: Sun, 08 Nov 2026 18:34:56 +0000
Message-ID: <585038.patch.441bb55752e9@nixpkgs.nixlore.dev>
In-Reply-To: <585038@nixpkgs.nixlore.dev>
References: <585038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585038/commits/441bb55752e92fb78c89ddba9bef1a07c5f711c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squawk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/squawk/package.nix b/pkgs/by-name/sq/squawk/package.nix
index 91ac896e0698..eb5af1e5f821 100644
--- a/pkgs/by-name/sq/squawk/package.nix
+++ b/pkgs/by-name/sq/squawk/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "squawk";
-  version = "2.70.0";
+  version = "2.72.0";
 
   src = fetchFromGitHub {
     owner = "sbdchd";
     repo = "squawk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D37eJT9A8hGi0E0kbjMjW9yitTbnHlKCE03y7p2A/us=";
+    hash = "sha256-na7xoj379NpCIB6kDNnMhwt2FaD4MI5Qrr4L/hjpFOo=";
   };
 
-  cargoHash = "sha256-AIKjV9bBhdA7vsTD9wtVwcgAlcvhrM8J+tIKPr+sUZA=";
+  cargoHash = "sha256-c65+X592lEFzdbeHLbZ2kVO89qUWj+rpKL3aHhZ73jU=";
 
   nativeBuildInputs = [
     pkg-config
