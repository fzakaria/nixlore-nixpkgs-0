From: "user.email" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] cargo-tauri: unbreak test app
Date: Sun, 10 Aug 2025 10:22:35 +0000
Message-ID: <432483.patch.08181f98f1de@nixpkgs.nixlore.dev>
In-Reply-To: <432483@nixpkgs.nixlore.dev>
References: <432483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432483/commits/08181f98f1de13622a4c3de2648db74955d8a0ae
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ffb03c81d204c090768024f76424d7bb05113577)
---
 pkgs/by-name/ca/cargo-tauri/test-app.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
index bfc6cac5eaae..fd5f5f359972 100644
--- a/pkgs/by-name/ca/cargo-tauri/test-app.nix
+++ b/pkgs/by-name/ca/cargo-tauri/test-app.nix
@@ -16,6 +16,7 @@
 let
   pnpm = pnpm_9;
 in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "test-app";
   inherit (cargo-tauri) version src;
@@ -35,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
 
     fetcherVersion = 1;
-    hash = "sha256-I++iYwqSxACmXFvfPYAnY/0WSWSY6ElJYnylJDC03D8=";
+    hash = "sha256-7F2vk6WUeXunTuXX9J0rVhl2I0ENYagRdqTy+WAXBB8=";
   };
 
   nativeBuildInputs = [
