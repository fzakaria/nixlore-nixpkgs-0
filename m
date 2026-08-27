From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qrencode: enable structuredAttrs
Date: Thu, 27 Aug 2026 11:02:32 +0000
Message-ID: <557018.patch.4f410a39a8be@nixpkgs.nixlore.dev>
In-Reply-To: <557018@nixpkgs.nixlore.dev>
References: <557018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557018/commits/4f410a39a8be269d7a867d4019a8acfaa968504c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrencode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qr/qrencode/package.nix b/pkgs/by-name/qr/qrencode/package.nix
index 37b4eeb47662..8fe9f7c1df28 100644
--- a/pkgs/by-name/qr/qrencode/package.nix
+++ b/pkgs/by-name/qr/qrencode/package.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://fukuchi.org/works/qrencode/";
     description = "C library and command line tool for encoding data in a QR Code symbol";
