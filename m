From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mediagoblin: use wtforms 3.2 for now
Date: Sat, 24 Oct 2026 18:33:52 +0000
Message-ID: <578423.patch.2549aec5cf27@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/2549aec5cf27ba6ae6d5c4c70cd777a0e4cb0587
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediagoblin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
index eb956ae26a84..0c77eb76dde8 100644
--- a/pkgs/by-name/me/mediagoblin/package.nix
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -13,6 +13,7 @@ let
   pythonPackages = python3Packages.overrideScope (
     final: prev: {
       paste = prev.paste.override { setuptools = prev.setuptools_80; };
+      wtforms = prev.wtforms_3_2;
     }
   );
 
