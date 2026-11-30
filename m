From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nam-shub-of-enki: add defelo as maintainer
Date: Mon, 30 Nov 2026 10:49:26 +0000
Message-ID: <595508.patch.f3ae2bc105a5@nixpkgs.nixlore.dev>
In-Reply-To: <595508@nixpkgs.nixlore.dev>
References: <595508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595508/commits/f3ae2bc105a5f699a62c74b81de3d683a16c90b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60a533607cab40eb211fd373618803e341178e55)
---
 pkgs/by-name/na/nam-shub-of-enki/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
index bc7a384462aa..af1b636edca5 100644
--- a/pkgs/by-name/na/nam-shub-of-enki/package.nix
+++ b/pkgs/by-name/na/nam-shub-of-enki/package.nix
@@ -114,7 +114,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       Additional configuration is needed for a working module. See the [upstream documentation](https://3.nam-shub-of-enki.iocaine.madhouse-project.org).
     '';
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sigmasquadron ];
+    maintainers = with lib.maintainers; [
+      defelo
+      sigmasquadron
+    ];
     inherit (iocaine.meta) platforms;
     homepage = "https://git.madhouse-project.org/iocaine/nam-shub-of-enki";
   };
