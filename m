From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh: reenable Hydra build
Date: Thu, 04 Jun 2026 21:18:25 +0000
Message-ID: <528135.patch.497b8cba8487@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135/commits/497b8cba84871b7154eda2382cf88d56647723ab
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 924c613dbc8b..1c6b211e8d3f 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -38,8 +38,6 @@ symlinkJoin {
       maintainers
       ;
 
-    # To prevent builds on hydra
-    hydraPlatforms = [ ];
     # prefer wrapper over the package
     priority = (unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
   };
