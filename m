From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cargo: enable structuredAttrs
Date: Fri, 04 Sep 2026 13:58:16 +0000
Message-ID: <559899.patch.05283c8449d1@nixpkgs.nixlore.dev>
In-Reply-To: <559899@nixpkgs.nixlore.dev>
References: <559899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559899/commits/05283c8449d1b6c613b7245fe5002aa52ea97d2a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 3fb4f948a223..64aa7d9cffd2 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -116,6 +116,8 @@ rustPlatform.buildRustPackage.override
       rustPlatform.rust.rustc.unwrapped
     ];
 
+    __structuredAttrs = true;
+
     meta = {
       homepage = "https://crates.io";
       description = "Downloads your Rust project's dependencies and builds your project";
