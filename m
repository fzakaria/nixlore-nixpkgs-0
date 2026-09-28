From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] systemd-lsp: cleanup
Date: Mon, 28 Sep 2026 17:31:22 +0000
Message-ID: <567956.patch.af6061dda6f0@nixpkgs.nixlore.dev>
In-Reply-To: <567956@nixpkgs.nixlore.dev>
References: <567956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567956/commits/af6061dda6f06b4c9866044e3590876f5e3e4c1e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemd-lsp/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
index 4ab5acfa026b..3782690e920f 100644
--- a/pkgs/by-name/sy/systemd-lsp/package.nix
+++ b/pkgs/by-name/sy/systemd-lsp/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  stdenv,
   versionCheckHook,
   writeShellApplication,
   curl,
@@ -58,7 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Language server implementation for systemd unit files made in Rust";
     homepage = "https://github.com/JFryy/systemd-lsp";
-    changelog = "https://github.com/JFryy/systemd-lsp/releases/tag/v${releaseDate}";
+    changelog = "https://github.com/JFryy/systemd-lsp/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mahyarmirrashed ];
     mainProgram = "systemd-lsp";
