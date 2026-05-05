From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quill-qr: set license
Date: Tue, 05 May 2026 19:13:27 +0000
Message-ID: <516987.patch.96b54b19433a@nixpkgs.nixlore.dev>
In-Reply-To: <516987@nixpkgs.nixlore.dev>
References: <516987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516987/commits/96b54b19433a2dfb09430a24e22a11dab30fd9e8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reason: could not find a license in the source code
---
 pkgs/by-name/qu/quill-qr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/quill-qr/package.nix b/pkgs/by-name/qu/quill-qr/package.nix
index 79b0c16cb4c0..2ede6e9feee2 100644
--- a/pkgs/by-name/qu/quill-qr/package.nix
+++ b/pkgs/by-name/qu/quill-qr/package.nix
@@ -45,5 +45,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/colonelpanic8/quill-qr";
     maintainers = with lib.maintainers; [ imalison ];
     platforms = with lib.platforms; linux;
+    license = lib.licenses.unfree;
   };
 }
