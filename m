From: "L14m" <liamthexpl0rer@l14mx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-udev-rules: add maintainer liamthexpl0rer
Date: Sun, 25 Oct 2026 13:23:34 +0000
Message-ID: <578797.patch.f4e8c7742fad@nixpkgs.nixlore.dev>
In-Reply-To: <578797@nixpkgs.nixlore.dev>
References: <578797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578797/commits/f4e8c7742fadeb11f127b29e37435c3562a3fd1b
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-udev-rules/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
index 5bb74b7f114d..2ddb9e41c9fc 100644
--- a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
+++ b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
@@ -42,6 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.cc0;
     maintainers = with lib.maintainers; [
       robinkrahl
+      liamthexpl0rer
     ];
   };
 })
