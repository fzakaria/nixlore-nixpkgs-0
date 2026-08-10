From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: add missing libcap-text-verifier
Date: Mon, 10 Aug 2026 05:07:42 +0000
Message-ID: <551008.patch.2e081737988c@nixpkgs.nixlore.dev>
In-Reply-To: <551008@nixpkgs.nixlore.dev>
References: <551008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551008/commits/2e081737988c8a5f0c8b79911c41fb2b87c6b38c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index d90fbafd93e8..af8feebd1a1b 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -748,6 +748,7 @@ let
                   kbd.dev
                   kmod.dev
                   libarchive.dev
+                  libcap-text-verifier
                   libxml2.bin
                   libxslt.bin
                   nixos-artwork.wallpapers.simple-dark-gray-bottom
