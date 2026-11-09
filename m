From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxus-cli: use system zstd
Date: Mon, 09 Nov 2026 02:54:35 +0000
Message-ID: <585236.patch.bae859316165@nixpkgs.nixlore.dev>
In-Reply-To: <585236@nixpkgs.nixlore.dev>
References: <585236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585236/commits/bae85931616558b93179abdb8541f9b2d285d5cb
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxus-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index f9c15e40761b..05d606f21f46 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -6,6 +6,7 @@
   cacert,
   libgit2,
   openssl,
+  zstd,
   rustfmt,
   installShellFiles,
   makeWrapper,
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libgit2
     openssl
+    zstd
   ];
 
   nativeCheckInputs = [
