From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slint-lsp: add jemalloc
Date: Sun, 08 Nov 2026 19:59:44 +0000
Message-ID: <585077.patch.1153475ba79c@nixpkgs.nixlore.dev>
In-Reply-To: <585077@nixpkgs.nixlore.dev>
References: <585077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585077/commits/1153475ba79c789181ece929d61206abd0c46562
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slint-lsp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
index fecddc13b453..2c6874a50754 100644
--- a/pkgs/by-name/sl/slint-lsp/package.nix
+++ b/pkgs/by-name/sl/slint-lsp/package.nix
@@ -13,6 +13,7 @@
   libxcb,
   libxkbcommon,
   wayland,
+  rust-jemalloc-sys,
   versionCheckHook,
   nix-update-script,
 }:
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libx11
     libxcursor
     libxi
+    rust-jemalloc-sys
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libxkbcommon
