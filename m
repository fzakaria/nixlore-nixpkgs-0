From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tauri: 2.12.2 -> 2.12.4
Date: Sun, 25 Oct 2026 23:22:02 +0000
Message-ID: <579014.patch.496eac76057d@nixpkgs.nixlore.dev>
In-Reply-To: <579014@nixpkgs.nixlore.dev>
References: <579014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579014/commits/496eac76057d87d06b86e32582904fd03b4f3e73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 8c955086b096..94daeb291595 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tauri";
-  version = "2.12.2";
+  version = "2.12.4";
 
   src = fetchFromGitHub {
     owner = "tauri-apps";
     repo = "tauri";
     tag = "tauri-cli-v${finalAttrs.version}";
-    hash = "sha256-GSxBnwMnsBrYxEbUs11MlQP/3/0F0QwOOnvCuz7B3+o=";
+    hash = "sha256-vTx/viT/F7Bux3jMxM/Y2uJ8RQ6orODScGCcvgpXhrU=";
   };
 
-  cargoHash = "sha256-qFJ0mA+kmhvXcjPaYnSr7gR2GZ2rfqcS1t2HMtAaFcc=";
+  cargoHash = "sha256-v0ZlUfgkWSOmiFhz5xjazcTU2yt3g/J4tAwsKTzwRj0=";
 
   __darwinAllowLocalNetworking = true;
 
