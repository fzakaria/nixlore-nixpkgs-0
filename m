From: "zerone-coder" <danielppanighel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] solarus: add zerone-coder as maintainer
Date: Thu, 20 Nov 2025 14:30:00 +0000
Message-ID: <463496.patch.6e40f1275a64@nixpkgs.nixlore.dev>
In-Reply-To: <463496@nixpkgs.nixlore.dev>
References: <463496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463496/commits/6e40f1275a64c01ccef67560743048d59fba752f
X-GitHub-Login: zerone-coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solarus-quest-editor: add zerone-coder as maintainer
---
 pkgs/by-name/so/solarus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
index f1e2f96d63df..4afe8ff29cd3 100644
--- a/pkgs/by-name/so/solarus/package.nix
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -79,5 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ marcin-serwin ];
     platforms = lib.platforms.linux;
+    # added zerone-coder as maintainer
   };
 })
