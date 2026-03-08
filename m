From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tauri_1: fix eval
Date: Sun, 08 Mar 2026 11:36:43 +0000
Message-ID: <497876.patch.17467ae8ce9e@nixpkgs.nixlore.dev>
In-Reply-To: <497876@nixpkgs.nixlore.dev>
References: <497876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497876/commits/17467ae8ce9e63d7b6dc850d27d3f2882ae10ae0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced in https://github.com/NixOS/nixpkgs/pull/483356.

(cherry picked from commit 99ae1d7c13f1576f7a47c4aeaffe685544b7a69e)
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
 
