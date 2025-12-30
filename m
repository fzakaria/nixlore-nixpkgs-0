From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.composer-local-repo-plugin: fix vendor hash
Date: Tue, 30 Dec 2025 19:08:43 +0000
Message-ID: <475380.patch.754f1f75a0db@nixpkgs.nixlore.dev>
In-Reply-To: <475380@nixpkgs.nixlore.dev>
References: <475380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475380/commits/754f1f75a0dbb3209be9fc643ccd9eff11119b3b
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-SL3HiYTVaUwcEfnRO932MWgOP1VRkxTl3lxLbW0qiTY= -> sha256-cup8maS9NkhdqTHoKJaH7r7AJQdkflWTvM6uIuxMPX0=
---
 .../php-packages/composer-local-repo-plugin/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/composer-local-repo-plugin/default.nix b/pkgs/development/php-packages/composer-local-repo-plugin/default.nix
index f3f70e9c4e09..29acc19bd47f 100644
--- a/pkgs/development/php-packages/composer-local-repo-plugin/default.nix
+++ b/pkgs/development/php-packages/composer-local-repo-plugin/default.nix
@@ -19,7 +19,7 @@ php.buildComposerWithPlugin {
   };
 
   composerLock = ./composer.lock;
-  vendorHash = "sha256-SL3HiYTVaUwcEfnRO932MWgOP1VRkxTl3lxLbW0qiTY=";
+  vendorHash = "sha256-cup8maS9NkhdqTHoKJaH7r7AJQdkflWTvM6uIuxMPX0=";
 
   meta = {
     changelog = "https://github.com/nix-community/composer-local-repo-plugin/releases/tag/${version}";
