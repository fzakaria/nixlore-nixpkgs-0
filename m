From: "Darth" <38585780+techie2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change Plymouth logo to new URL and hash
Date: Wed, 26 Nov 2025 18:52:07 +0000
Message-ID: <465328.patch.e6e758d92082@nixpkgs.nixlore.dev>
In-Reply-To: <465328@nixpkgs.nixlore.dev>
References: <465328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465328/commits/e6e758d920825a06880fd1c0d4f0cfe70d500d81
X-GitHub-Login: techie2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the logo URL and SHA256 hash for the splash screen.

The example pointed to an unavailable resource and so resulted in an error when the user copied it verbatim into their configuration.
---
 nixos/modules/system/boot/plymouth.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 3636503992c5..a70bfbd6a09c 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -156,8 +156,8 @@ in
         defaultText = literalExpression ''"''${pkgs.nixos-icons}/share/icons/hicolor/48x48/apps/nix-snowflake-white.png"'';
         example = literalExpression ''
           pkgs.fetchurl {
-            url = "https://nixos.org/logo/nixos-hires.png";
-            sha256 = "1ivzgd7iz0i06y36p8m5w48fd8pjqwxhdaavc0pxs7w1g7mcy5si";
+            url = "https://brand.nixos.org/logos/nixos-logo-default-gradient-white-regular-horizontal-recommended.svg";
+            sha256 = "sha256-zCQDqFrqkJu/so4rCoblYJHEkPR8KiE1C1cKf7xqGZo=";
           }
         '';
         description = ''
