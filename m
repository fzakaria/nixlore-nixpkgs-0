From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-v5: fix build with system oniguruma
Date: Tue, 10 Nov 2026 23:02:48 +0000
Message-ID: <586448.patch.f1c5bacb5981@nixpkgs.nixlore.dev>
In-Reply-To: <586448@nixpkgs.nixlore.dev>
References: <586448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586448/commits/f1c5bacb5981348d991fe9d62dc8b23edf3c2d06
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-v5/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-v5/package.nix b/pkgs/by-name/ca/cargo-v5/package.nix
index ac3a972390c3..3f9ef8d804ee 100644
--- a/pkgs/by-name/ca/cargo-v5/package.nix
+++ b/pkgs/by-name/ca/cargo-v5/package.nix
@@ -6,6 +6,7 @@
   dbus,
   udev,
   openssl,
+  oniguruma,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-v5";
@@ -25,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     udev
     openssl
+    oniguruma
   ];
 
   meta = {
