From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxMainline: 1.31.7 -> 1.31.8
Date: Sun, 25 Oct 2026 17:12:47 +0000
Message-ID: <578902.patch.6430b2689686@nixpkgs.nixlore.dev>
In-Reply-To: <578902@nixpkgs.nixlore.dev>
References: <578902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578902/commits/6430b2689686d7602efdee5b718747dd107652a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nginx/nginx/releases/tag/release-1.31.8
(cherry picked from commit 4ee535b889d0aa5a5fad769137bea95ba92bc4b6)
---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 3ff324468e66..953b95ff0c38 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.31.7";
-  hash = "sha256-ieqKPcFxUR9zJQQ7UOTANiSNn61f637ICcC4LV30LGU=";
+  version = "1.31.8";
+  hash = "sha256-BlK3YLO3ctLsF7R8L8FdmpXm/jXNW4d+rcGmLZvHWvE=";
 }
