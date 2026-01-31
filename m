From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tauri_1: fix eval
Date: Sat, 31 Jan 2026 13:13:24 +0000
Message-ID: <485618.patch.99ae1d7c13f1@nixpkgs.nixlore.dev>
In-Reply-To: <485618@nixpkgs.nixlore.dev>
References: <485618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485618/commits/99ae1d7c13f1576f7a47c4aeaffe685544b7a69e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced in https://github.com/NixOS/nixpkgs/pull/483356.
---
 pkgs/by-name/ca/cargo-tauri_1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-tauri_1/package.nix b/pkgs/by-name/ca/cargo-tauri_1/package.nix
index fd19b708fdcd..fc6638e8514a 100644
--- a/pkgs/by-name/ca/cargo-tauri_1/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri_1/package.nix
@@ -46,7 +46,7 @@ cargo-tauri.overrideAttrs (
     };
 
     passthru = {
-      inherit (oldAttrs.passthru) hook;
+      inherit (oldAttrs.passthru) hook gst-plugin;
       tests = { inherit (oldAttrs.passthru.tests) version; };
     };
 
