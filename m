From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxStable: 1.30.5 -> 1.30.6
Date: Thu, 15 Oct 2026 06:13:45 +0000
Message-ID: <574270.patch.79d0e88fccce@nixpkgs.nixlore.dev>
In-Reply-To: <574270@nixpkgs.nixlore.dev>
References: <574270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574270/commits/79d0e88fccce2b8ff454a8da7e81340ded74e2a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nginx.org/en/CHANGES-1.30

fixes
- CVE-2026-15176
- CVE-2026-93479
- CVE-2026-95101
- CVE-2026-97629
- CVE-2026-97205

(cherry picked from commit 36ff115a154246ebbc25c6bc417dbef9c8e4d788)
---
 pkgs/servers/http/nginx/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 389192e96cd3..72e2e43222ad 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.30.5";
-  hash = "sha256-bCBWWqIyXLgiFq6AT0pP8YdReQFHWaOBxC3cjhHEkG0=";
+  version = "1.30.6";
+  hash = "sha256-PPRvXtdQTUYBJYZre+qZ+zV/MdiH4uY7NVAzEOm4tsg=";
 }
