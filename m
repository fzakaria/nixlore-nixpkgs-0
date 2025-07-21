From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: remove spawn
Date: Mon, 21 Jul 2025 16:48:35 +0000
Message-ID: <427195.patch.04f62c8c0a65@nixpkgs.nixlore.dev>
In-Reply-To: <427195@nixpkgs.nixlore.dev>
References: <427195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427195/commits/04f62c8c0a65f78097c3ce632473bc86333e0a28
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c1d6a725a93c0e2f311f42043254fe2e9b3247c)
---
 nixos/modules/services/web-apps/peertube.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 7eb61da55bad..c4b0186a77b4 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -32,7 +32,6 @@ let
     "@obsolete"
     "@privileged"
     "@setuid"
-    "@spawn"
   ];
 
   cfgService = {
