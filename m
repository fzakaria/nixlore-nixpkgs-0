From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass-cli: 2.8.0 -> 2.8.1
Date: Sun, 06 Dec 2026 14:00:07 +0000
Message-ID: <598320.patch.f241227c4888@nixpkgs.nixlore.dev>
In-Reply-To: <598320@nixpkgs.nixlore.dev>
References: <598320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598320/commits/f241227c48884271c46236985b745076eba1bf63
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/protonpass/pass-cli/blob/main/CHANGELOG.md
Diff: https://github.com/protonpass/pass-cli/compare/2.8.0...2.8.1
---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 29e3f1f900c2..7fd27087fed2 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proton-pass-cli";
-  version = "2.8.0";
+  version = "2.8.1";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "protonpass";
     repo = "pass-cli";
     tag = finalAttrs.version;
-    hash = "sha256-Vb7W4OmTHWoDSxgnlRezfW3B3J/uvw3Ce+pBJt+Adus=";
+    hash = "sha256-YlBTTRkeJOr6NcL5A7KaXQddSjzfsSQCtsgZEk004Zo=";
   };
 
-  cargoHash = "sha256-RxXg6PMwkZoDI4UMqEYWi5ITUP7L+D0gncN5360F3dM=";
+  cargoHash = "sha256-ojEu303Fw6Kp3LfL6eGBVsK1HHJpKUCWf8Kw/WTQzDA=";
 
   # pass-uniffi-bindgen generates the Python bindings via maturin; its source
   # directory is not published in the GitHub repo, so it can't be a member
