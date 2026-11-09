From: "evolve" <evolve@imp-network.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-tui: use system sqlite
Date: Mon, 09 Nov 2026 15:28:24 +0000
Message-ID: <585527.patch.563b41122f0c@nixpkgs.nixlore.dev>
In-Reply-To: <585527@nixpkgs.nixlore.dev>
References: <585527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585527/commits/563b41122f0cdc9db77e1475e97ff5960f6afc1d
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-tui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
index 5ec11430eaf1..fe9a72c6987f 100644
--- a/pkgs/by-name/je/jellyfin-tui/package.nix
+++ b/pkgs/by-name/je/jellyfin-tui/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   mpv,
+  sqlite,
   nix-update-script,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -28,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     mpv
+    sqlite
   ];
 
   nativeInstallCheckInputs = [
