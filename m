From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxMainline: 1.31.4 -> 1.31.5
Date: Fri, 18 Sep 2026 20:17:36 +0000
Message-ID: <564705.patch.345c3b08eee0@nixpkgs.nixlore.dev>
In-Reply-To: <564705@nixpkgs.nixlore.dev>
References: <564705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564705/commits/345c3b08eee0e229f83e4347883c23ff60cd2206
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nginx/nginx/releases/tag/release-1.31.5
https://github.com/nginx/nginx/releases/tag/release-1.31.6
(cherry picked from commit d0723cadfde8d5bb14fc552084975f5a2b4aa81e)
---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 58bbfb93e598..71e52d995183 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.31.5";
-  hash = "sha256-6VFgfVNINmJL02trRacdv7BVI33q43ONprvzJw2tonk=";
+  version = "1.31.6";
+  hash = "sha256-l07VKYpeOY4AhwTtXbKE5lX8JwxZZJPbzK2kUkSPyfE=";
 }
