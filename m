From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: remove spawn
Date: Mon, 21 Jul 2025 10:53:20 +0000
Message-ID: <427111.patch.1c1d6a725a93@nixpkgs.nixlore.dev>
In-Reply-To: <427111@nixpkgs.nixlore.dev>
References: <427111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427111/commits/1c1d6a725a93c0e2f311f42043254fe2e9b3247c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 76e95cfe52e0..d6074d1c6146 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -34,7 +34,6 @@ let
     "@obsolete"
     "@privileged"
     "@setuid"
-    "@spawn"
   ];
 
   cfgService = {
