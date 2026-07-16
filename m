From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxMainline: 1.31.2 -> 1.31.3
Date: Thu, 16 Jul 2026 07:17:44 +0000
Message-ID: <542489.patch.235ce217a8be@nixpkgs.nixlore.dev>
In-Reply-To: <542489@nixpkgs.nixlore.dev>
References: <542489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542489/commits/235ce217a8be9b2c74c3cbe49412856829052e1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nginx/nginx/releases/tag/release-1.31.3

fixes:
- CVE-2026-42533
- CVE-2026-60005
- CVE-2026-56434

(cherry picked from commit 16d3d4fb6d7b194b01ac1091448a3f2174f7d236)
---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index ffdd1b43b0f5..6ebaf7704ae6 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.31.2";
-  hash = "sha256-ryqVfEHaY23cT4g+RSPG0UC0eE285CAAw2SuUJKqRzw=";
+  version = "1.31.3";
+  hash = "sha256-p2V8UIEcLZLZiVOV6Lhz72A5gULE2yHrZHgRw49t1SU=";
 }
