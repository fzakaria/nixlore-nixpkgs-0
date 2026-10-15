From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxMainline: 1.31.6 -> 1.31.7
Date: Thu, 15 Oct 2026 06:13:44 +0000
Message-ID: <574270.patch.6d05b756e3f0@nixpkgs.nixlore.dev>
In-Reply-To: <574270@nixpkgs.nixlore.dev>
References: <574270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574270/commits/6d05b756e3f08c8eaa10911536e2cc3c9708029b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nginx.org/en/CHANGES

fixes
- CVE-2026-15176
- CVE-2026-93479
- CVE-2026-95101
- CVE-2026-97629
- CVE-2026-97205

(cherry picked from commit 22e558071c33e93dd30ac4f8d1c306ba8c959eef)
---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 71e52d995183..3ff324468e66 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.31.6";
-  hash = "sha256-l07VKYpeOY4AhwTtXbKE5lX8JwxZZJPbzK2kUkSPyfE=";
+  version = "1.31.7";
+  hash = "sha256-ieqKPcFxUR9zJQQ7UOTANiSNn61f637ICcC4LV30LGU=";
 }
