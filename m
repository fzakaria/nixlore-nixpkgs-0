From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc-unwrapped: Add meta.mainProgram
Date: Thu, 26 Feb 2026 22:36:47 +0000
Message-ID: <494502.patch.9df667c84a6f@nixpkgs.nixlore.dev>
In-Reply-To: <494502@nixpkgs.nixlore.dev>
References: <494502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494502/commits/9df667c84a6f3a09c56a6be4dafa7c169b49e1c2
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index ff2d0782ce61..8b816b08f9b2 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -458,6 +458,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://www.rust-lang.org/";
     description = "Safe, concurrent, practical language";
+    mainProgram = "rustc";
     teams = [ lib.teams.rust ];
     license = [
       lib.licenses.mit
