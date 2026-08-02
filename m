From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nginxModules.video-thumbextractor: mark as broken
Date: Sun, 02 Aug 2026 10:13:51 +0000
Message-ID: <548381.patch.3dd00f8ea070@nixpkgs.nixlore.dev>
In-Reply-To: <548381@nixpkgs.nixlore.dev>
References: <548381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548381/commits/3dd00f8ea070ecfb124277b5a9172a46184d68aa
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/video-thumbextractor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/nginx/modules/video-thumbextractor/package.nix b/pkgs/servers/http/nginx/modules/video-thumbextractor/package.nix
index 54070a0ea7e0..90e4822ab46a 100644
--- a/pkgs/servers/http/nginx/modules/video-thumbextractor/package.nix
+++ b/pkgs/servers/http/nginx/modules/video-thumbextractor/package.nix
@@ -27,5 +27,6 @@ mkNginxPlugin (finalAttrs: {
     homepage = "https://github.com/wandenberg/nginx-video-thumbextractor-module";
     license = lib.licenses.gpl3;
     maintainers = [ ];
+    broken = true;
   };
 })
