From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] rustdesk-server: fix forced system zstd
Date: Thu, 29 Oct 2026 06:10:30 +0000
Message-ID: <580394.patch.97ab8389bd67@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/97ab8389bd67dd8dcffcfcf6ed599355ce81f50a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-server/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-server/package.nix b/pkgs/by-name/ru/rustdesk-server/package.nix
index 9ce7b5bf7414..83c097780431 100644
--- a/pkgs/by-name/ru/rustdesk-server/package.nix
+++ b/pkgs/by-name/ru/rustdesk-server/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libsodium,
   sqlite,
+  zstd,
   nix-update-script,
   testers,
   rustdesk-server,
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libsodium
     sqlite
+    zstd
   ];
 
   passthru = {
