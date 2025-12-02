From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-loki,promtail: 3.5.8 -> 3.6.2
Date: Tue, 02 Dec 2025 19:11:23 +0000
Message-ID: <467232.patch.5744ae883590@nixpkgs.nixlore.dev>
In-Reply-To: <467232@nixpkgs.nixlore.dev>
References: <467232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467232/commits/5744ae883590ddd5ec389bd8f15dfcb1d77a6ba1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/loki/releases/tag/v3.6.2

https://github.com/grafana/loki/releases/tag/v3.6.1

https://github.com/grafana/loki/releases/tag/v3.6.0
(cherry picked from commit c3964a5c4081628527ddecebb4eece3deb4d4868)
---
 pkgs/by-name/gr/grafana-loki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index c7bfe7fbae66..e9fad41f0b2f 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -12,14 +12,14 @@
 }:
 
 buildGoModule rec {
-  version = "3.5.8";
+  version = "3.6.2";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${version}";
-    hash = "sha256-BTAjlA8jk75tkgUpSJrEe4m9aVUav3eeTk7IjT2AYlY=";
+    hash = "sha256-7Z1TzAtKBrivnpkgipWK33Yyc6yguoNuinqSvG5gvXM=";
   };
 
   vendorHash = null;
