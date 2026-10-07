From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkinstall: add philiptaron as maintainer
Date: Wed, 07 Oct 2026 20:36:49 +0000
Message-ID: <571491.patch.2e28f9685592@nixpkgs.nixlore.dev>
In-Reply-To: <571491@nixpkgs.nixlore.dev>
References: <571491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571491/commits/2e28f96855923278f81e415a447ac789db554a36
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ch/checkinstall/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/checkinstall/package.nix b/pkgs/by-name/ch/checkinstall/package.nix
index 974e8d4d0690..12c295231a07 100644
--- a/pkgs/by-name/ch/checkinstall/package.nix
+++ b/pkgs/by-name/ch/checkinstall/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/ssgelm/checkinstall";
     description = "Tool for automatically generating Slackware, RPM or Debian packages when doing `make install`";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ philiptaron ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
   };
