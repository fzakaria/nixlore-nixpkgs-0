From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxMainline: 1.31.10 -> 1.31.11
Date: Wed, 09 Dec 2026 22:48:59 +0000
Message-ID: <600070.patch.6dd7e2ef8176@nixpkgs.nixlore.dev>
In-Reply-To: <600070@nixpkgs.nixlore.dev>
References: <600070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600070/commits/6dd7e2ef8176a097e0c050b4fa41bac3a2f84200
X-GitHub-Login: nixpkgs-ci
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
index 03aaadf0fc5d..4fe26571cf35 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,7 +1,7 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.31.10";
-  hash = "sha256-qbaQlX/KhKva6Km1LWaxu0WSgtfwH+S5S0mO2Ol3vbM=";
+  version = "1.31.11";
+  hash = "sha256-cKlCPArbgsYJLOKu17ckwPtaUMoVdJsb429ddusZkV4=";
   flavor = "mainline";
 }
