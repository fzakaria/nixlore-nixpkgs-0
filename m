From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] freerdp: change maintainers
Date: Sat, 17 Jan 2026 18:27:07 +0000
Message-ID: <481111.patch.4c8f056a4ed8@nixpkgs.nixlore.dev>
In-Reply-To: <481111@nixpkgs.nixlore.dev>
References: <481111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481111/commits/4c8f056a4ed8351ba07d5a073f3e742118eee3da
X-GitHub-Login: nixpkgs-ci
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
index ed58757fa33f..b8bfd2e52c9f 100644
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
