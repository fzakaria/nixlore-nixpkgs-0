From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.limit-speed: 0.1-unstable-2014-03-21 -> 0.1
Date: Mon, 03 Aug 2026 01:29:00 +0000
Message-ID: <548636.patch.358b95d38b97@nixpkgs.nixlore.dev>
In-Reply-To: <548636@nixpkgs.nixlore.dev>
References: <548636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548636/commits/358b95d38b978f3387d89aea8dd26e41fb762b6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/limit-speed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/limit-speed/package.nix b/pkgs/servers/http/nginx/modules/limit-speed/package.nix
index 41ccaaa2a14c..e8b91c5d8610 100644
--- a/pkgs/servers/http/nginx/modules/limit-speed/package.nix
+++ b/pkgs/servers/http/nginx/modules/limit-speed/package.nix
@@ -6,7 +6,7 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "limit-speed";
-  version = "0.1-unstable-2014-03-21";
+  version = "0.1";
 
   src = fetchFromGitHub {
     owner = "yaoweibin";
