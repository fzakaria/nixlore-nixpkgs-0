From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: fix meta.license
Date: Mon, 03 Nov 2025 20:38:05 +0000
Message-ID: <458234.patch.c4e7325bc891@nixpkgs.nixlore.dev>
In-Reply-To: <458234@nixpkgs.nixlore.dev>
References: <458234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458234/commits/c4e7325bc89113a09f03a945d0b4ba0542426ec6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php/builders/v1/build-composer-with-plugin.nix              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/php/builders/v1/build-composer-with-plugin.nix b/pkgs/build-support/php/builders/v1/build-composer-with-plugin.nix
index e199000f4f7b..567e8cd629ce 100644
--- a/pkgs/build-support/php/builders/v1/build-composer-with-plugin.nix
+++ b/pkgs/build-support/php/builders/v1/build-composer-with-plugin.nix
@@ -15,7 +15,7 @@ let
       builtins.toJSON {
         name = "nix/plugin";
         description = "Nix Composer plugin";
-        license = "MIT";
+        license = lib.licenses.mit;
         require = {
           "${pluginName}" = "${pluginVersion}";
         };
