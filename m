From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-public-api: 0.52.0 -> 0.53.0
Date: Tue, 01 Dec 2026 06:43:18 +0000
Message-ID: <595971.patch.9c08080d3a8f@nixpkgs.nixlore.dev>
In-Reply-To: <595971@nixpkgs.nixlore.dev>
References: <595971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595971/commits/9c08080d3a8f47d2ca0de72803c974acbb319c9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-public-api/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-public-api/package.nix b/pkgs/by-name/ca/cargo-public-api/package.nix
index 33b482856168..6aafcc09c5bf 100644
--- a/pkgs/by-name/ca/cargo-public-api/package.nix
+++ b/pkgs/by-name/ca/cargo-public-api/package.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-public-api";
-  version = "0.52.0";
+  version = "0.53.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Z0r3lcuteU3DcXarBInYzkMaJSwfStdGi6ng2uRMXn8=";
+    hash = "sha256-iB5frHE/e+5d49C4CP/M+aL0PIWfqB9bgrjw/uTwfOw=";
   };
 
-  cargoHash = "sha256-k846yNUwytLTDjrEwQU5eMj2jIuAI6B1RtttZluijDY=";
+  cargoHash = "sha256-2fB7iQsoQCRb7e35GX79KLSSxEubBAT2lpz9ZeCNmOw=";
 
   nativeBuildInputs = [ pkg-config ];
 
