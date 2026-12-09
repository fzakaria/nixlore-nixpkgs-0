From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxMainline: 1.31.10 -> 1.31.11
Date: Wed, 09 Dec 2026 16:38:42 +0000
Message-ID: <599915.patch.fba9824773d0@nixpkgs.nixlore.dev>
In-Reply-To: <599915@nixpkgs.nixlore.dev>
References: <599915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599915/commits/fba9824773d03cb6b87e3e882504d5a568694f1b
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:
  - CVE-2026-137663
  - CVE-2026-141128
  - CVE-2026-141132
  - CVE-2026-141133
  - CVE-2026-141135
  - CVE-2026-141138

https://nginx.org/en/CHANGES

(cherry picked from commit 2da12483dbc3b002bd8ca0f19fbc5287ca26af49)
---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 7edd59969ef3..22b9954d8e2c 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.31.10";
-  hash = "sha256-qbaQlX/KhKva6Km1LWaxu0WSgtfwH+S5S0mO2Ol3vbM=";
+  version = "1.31.11";
+  hash = "sha256-cKlCPArbgsYJLOKu17ckwPtaUMoVdJsb429ddusZkV4=";
 }
