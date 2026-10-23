From: "Aveline Noir" <jm5905938@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] trinity: add jm5905938 as maintainer
Date: Fri, 23 Oct 2026 10:48:45 +0000
Message-ID: <577754.patch.b607c0156bba@nixpkgs.nixlore.dev>
In-Reply-To: <577754@nixpkgs.nixlore.dev>
References: <577754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577754/commits/b607c0156bbabaf53d90889e9a0df7eacffdcd2e
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trinity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trinity/package.nix b/pkgs/by-name/tr/trinity/package.nix
index 27d7977c7e45..4aa2edd923c7 100644
--- a/pkgs/by-name/tr/trinity/package.nix
+++ b/pkgs/by-name/tr/trinity/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "trinity";
     homepage = "https://github.com/kernelslacker/trinity";
     license = lib.licenses.gpl2Only;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jm5905938 ];
     platforms = lib.platforms.linux;
   };
 })
