From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfmt: update homepage
Date: Tue, 04 Aug 2026 19:31:35 +0000
Message-ID: <549268.patch.08705e57136f@nixpkgs.nixlore.dev>
In-Reply-To: <549268@nixpkgs.nixlore.dev>
References: <549268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549268/commits/08705e57136f1f345bd4d15dc4bebb4a0aacb083
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minor irk I felt the need to rectify :p
---
 pkgs/development/compilers/rust/rustfmt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
index 0398dcc9fe0a..20707b693088 100644
--- a/pkgs/development/compilers/rust/rustfmt.nix
+++ b/pkgs/development/compilers/rust/rustfmt.nix
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Tool for formatting Rust code according to style guidelines";
-    homepage = "https://github.com/rust-lang-nursery/rustfmt";
+    homepage = "https://github.com/rust-lang/rustfmt";
     license = with lib.licenses; [
       mit
       asl20
