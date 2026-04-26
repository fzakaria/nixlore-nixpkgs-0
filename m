From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rPackages: set meta.generated
Date: Sun, 26 Apr 2026 22:56:40 +0000
Message-ID: <513810.patch.921c1eb82028@nixpkgs.nixlore.dev>
In-Reply-To: <513810@nixpkgs.nixlore.dev>
References: <513810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513810/commits/921c1eb820284a4c7323a1b0c013282e82482054
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0eb36b2bf7a4..d9a3e27ce6db 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -70,6 +70,7 @@ let
         meta.hydraPlatforms = hydraPlatforms;
         meta.broken = broken;
         meta.maintainers = maintainers;
+        meta.generated = true;
       }
     );
 
