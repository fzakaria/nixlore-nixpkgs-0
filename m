From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krankerl: fix build with system libgit2
Date: Tue, 10 Nov 2026 15:08:45 +0000
Message-ID: <586171.patch.b4e40bb54b1f@nixpkgs.nixlore.dev>
In-Reply-To: <586171@nixpkgs.nixlore.dev>
References: <586171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586171/commits/b4e40bb54b1ff6267b550e718f8cf78757b0d4d4
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krankerl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/kr/krankerl/package.nix b/pkgs/by-name/kr/krankerl/package.nix
index 68bb540847a3..1fec831f2859 100644
--- a/pkgs/by-name/kr/krankerl/package.nix
+++ b/pkgs/by-name/kr/krankerl/package.nix
@@ -7,6 +7,7 @@
   dbus,
   sqlite,
   file,
+  libgit2,
   makeWrapper,
 }:
 
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     dbus
     sqlite
+    libgit2
   ];
 
   nativeCheckInputs = [
