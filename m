From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repseek: mark as broken
Date: Mon, 28 Sep 2026 18:01:30 +0000
Message-ID: <567968.patch.4e94184f84e0@nixpkgs.nixlore.dev>
In-Reply-To: <567968@nixpkgs.nixlore.dev>
References: <567968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567968/commits/4e94184f84e057ad26813d80a866658e196b145b
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repseek/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/repseek/package.nix b/pkgs/by-name/re/repseek/package.nix
index a571b7502e2c..c4c8a69a61bd 100644
--- a/pkgs/by-name/re/repseek/package.nix
+++ b/pkgs/by-name/re/repseek/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://bioinfo.mnhn.fr/abi/public/RepSeek";
     maintainers = [ lib.maintainers.bzizou ];
     license = lib.licenses.lgpl21;
+    problems.broken.message = "repseek is broken because its upstream sources (https://bioinfo.mnhn.fr and http://wwwabi.snv.jussieu.fr) are no longer available and the tarball is not archived anywhere; it is superseded by obitools4.";
   };
 
 })
