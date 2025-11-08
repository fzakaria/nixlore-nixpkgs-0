From: "Commentator2.0" <46420447+CommentatorForAll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: fix broken string escape
Date: Sat, 08 Nov 2025 19:02:41 +0000
Message-ID: <459841.patch.ee911c1f6ae5@nixpkgs.nixlore.dev>
In-Reply-To: <459841@nixpkgs.nixlore.dev>
References: <459841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459841/commits/ee911c1f6ae59ce519046a07d5696da9217331c5
X-GitHub-Login: CommentatorForAll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index efe9abd37a01..d937eb60bdea 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -578,7 +578,7 @@ in
               add_header Cache-Control "public";
             '';
           };
-          "~ ^/.*-([A-Za-z0-9]+)\.webmanifest$" = {
+          "~ ^/.*-([A-Za-z0-9]+)\\.webmanifest$" = {
             root = cfg.package.web;
             extraConfig = ''
               access_log off;
