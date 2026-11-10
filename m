From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitritter: add missing sqlite dependency
Date: Tue, 10 Nov 2026 10:26:20 +0000
Message-ID: <586031.patch.e39ece893d85@nixpkgs.nixlore.dev>
In-Reply-To: <586031@nixpkgs.nixlore.dev>
References: <586031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586031/commits/e39ece893d8549175630848b279b29c9d75947aa
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570940
---
 pkgs/by-name/bi/bitritter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bi/bitritter/package.nix b/pkgs/by-name/bi/bitritter/package.nix
index bcc12a057cff..559738f69f38 100644
--- a/pkgs/by-name/bi/bitritter/package.nix
+++ b/pkgs/by-name/bi/bitritter/package.nix
@@ -12,6 +12,7 @@
   desktop-file-utils,
   openssl,
   libadwaita,
+  sqlite,
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openssl
     libadwaita
+    sqlite
   ];
 
   mesonBuildType = "release";
