From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkp224o: add enovamaker as maintainer
Date: Wed, 21 Oct 2026 13:23:17 +0000
Message-ID: <576831.patch.cfc502bfa8a9@nixpkgs.nixlore.dev>
In-Reply-To: <576831@nixpkgs.nixlore.dev>
References: <576831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576831/commits/cfc502bfa8a9485ea94ce37dfcc504d1becf5408
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkp224o has maintainers = [ ] on master. I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/mk/mkp224o/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mkp224o/package.nix b/pkgs/by-name/mk/mkp224o/package.nix
index 671917201b64..b41487062615 100644
--- a/pkgs/by-name/mk/mkp224o/package.nix
+++ b/pkgs/by-name/mk/mkp224o/package.nix
@@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/cathugger/mkp224o";
     license = lib.licenses.cc0;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
   };
 }
