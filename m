From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zellij-unwrapped: add missing system libs
Date: Fri, 16 Oct 2026 18:42:47 +0000
Message-ID: <574934.patch.bcb4380339a6@nixpkgs.nixlore.dev>
In-Reply-To: <574934@nixpkgs.nixlore.dev>
References: <574934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574934/commits/bcb4380339a6dd8b4ae66fc995b6b2676fd9a812
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index 9e00367bd95f..c68b21904540 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -8,6 +8,7 @@
   curl,
   libssh2,
   openssl,
+  sqlite,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
@@ -52,6 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     curl
     libssh2
     openssl
+    sqlite
   ];
 
   nativeCheckInputs = [
