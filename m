From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plymouth: add bash to buildInputs
Date: Tue, 16 Jun 2026 16:28:39 +0000
Message-ID: <532372.patch.bb6eada71568@nixpkgs.nixlore.dev>
In-Reply-To: <532372@nixpkgs.nixlore.dev>
References: <532372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532372/commits/bb6eada7156875dee614ffc4d71f03c013176d46
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plymouth/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/plymouth/package.nix b/pkgs/by-name/pl/plymouth/package.nix
index d310814f1cc7..03386071bf0c 100644
--- a/pkgs/by-name/pl/plymouth/package.nix
+++ b/pkgs/by-name/pl/plymouth/package.nix
@@ -20,6 +20,7 @@
   systemd,
   xkeyboard-config,
   fontconfig,
+  bashNonInteractive,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
@@ -63,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     gtk3
     libdrm
     libevdev
