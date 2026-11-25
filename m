From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routinator: 0.16.1 -> 0.16.2
Date: Wed, 25 Nov 2026 19:08:46 +0000
Message-ID: <593234.patch.67ac22df54f8@nixpkgs.nixlore.dev>
In-Reply-To: <593234@nixpkgs.nixlore.dev>
References: <593234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593234/commits/67ac22df54f879975b624b9e74aecae41d2c42a0
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/routinator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/routinator/package.nix b/pkgs/by-name/ro/routinator/package.nix
index eebff2cbbb5f..546b5b9038e1 100644
--- a/pkgs/by-name/ro/routinator/package.nix
+++ b/pkgs/by-name/ro/routinator/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "routinator";
-  version = "0.16.1";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "NLnetLabs";
     repo = "routinator";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6X4hQDvFSxht2ehEk5h5n+gV5C+UqOyYFVccgmFwEro=";
+    hash = "sha256-ypdbZgIJDP+VX9iKPYUck4eJvw066N8X0GRjPrHjuX0=";
   };
 
-  cargoHash = "sha256-A4DbwsJrWBsHQqR3xteR974lui61c0OWBkj/d3I2ApI=";
+  cargoHash = "sha256-ljIe4O2D66wUDTR/hZO+8OFR7qeF5D/qVaZSlf3BZ1g=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ aws-lc ];
