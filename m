From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginx: 1.28.2 -> 1.28.3
Date: Tue, 24 Mar 2026 20:07:29 +0000
Message-ID: <503140.patch.4c0833faf62e@nixpkgs.nixlore.dev>
In-Reply-To: <503140@nixpkgs.nixlore.dev>
References: <503140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503140/commits/4c0833faf62ee33730111e1bb154f67730c916f6
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nginx/nginx/releases/tag/release-1.28.3
https://nginx.org/en/CHANGES-1.28

fixes:
  - CVE-2026-27654
  - CVE-2026-27784
  - CVE-2026-32647
  - CVE-2026-27651
  - CVE-2026-28753
  - CVE-2026-28755
---
 pkgs/servers/http/nginx/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index baead60d7658..7191c6d93fd3 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.28.2";
-  hash = "sha256-IOXg8skXrPtREg7sL7qaS6Th4Q/ShGUGfMh6fYGoKaM=";
+  version = "1.28.3";
+  hash = "sha256-LJapRr+wiCohdE7UKXcKISOuGCjHxIZlCSmT3e6RqRg=";
 }
