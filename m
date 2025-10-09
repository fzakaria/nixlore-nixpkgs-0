From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garden-of-coloured-lights: add maintainer iedame
Date: Thu, 09 Oct 2025 20:05:56 +0000
Message-ID: <450423.patch.42e7b546e995@nixpkgs.nixlore.dev>
In-Reply-To: <450423@nixpkgs.nixlore.dev>
References: <450423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450423/commits/42e7b546e995d448c6e31d88c50007594b76b379
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garden-of-coloured-lights/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/garden-of-coloured-lights/package.nix b/pkgs/by-name/ga/garden-of-coloured-lights/package.nix
index 4ad230655160..a851110e7e12 100644
--- a/pkgs/by-name/ga/garden-of-coloured-lights/package.nix
+++ b/pkgs/by-name/ga/garden-of-coloured-lights/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Old-school vertical shoot-em-up / bullet hell";
     mainProgram = "garden";
     homepage = "https://sourceforge.net/projects/garden/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     license = lib.licenses.gpl3;
   };
 })
