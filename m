From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] freerdp: change maintainers
Date: Tue, 06 Jan 2026 06:53:26 +0000
Message-ID: <477371.patch.cb2898fa41aa@nixpkgs.nixlore.dev>
In-Reply-To: <477371@nixpkgs.nixlore.dev>
References: <477371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477371/commits/cb2898fa41aac7e3ab633670b6d82b754d426320
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peterhoeg wanted to step down as mantainer
https://github.com/NixOS/nixpkgs/pull/393673#issuecomment-2760847769,
I added myself as a maintainer.

(cherry picked from commit 443f2e7234147583ecbfbcf754f2697e8280a479)
---
 pkgs/by-name/fr/freerdp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 4d5afbe8e789..429a476b4974 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -226,7 +226,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.freerdp.com/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [ deimelias ];
     platforms = lib.platforms.unix;
   };
 })
