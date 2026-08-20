From: "Etienne Lescot" <etiennelescot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openscreen: drop Renna42 as maintainer, per their note in #554708
Date: Thu, 20 Aug 2026 14:34:32 +0000
Message-ID: <554713.patch.f91c2760b808@nixpkgs.nixlore.dev>
In-Reply-To: <554713@nixpkgs.nixlore.dev>
References: <554713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554713/commits/f91c2760b80832f9e63ea76ba02be33ecfa4affe
X-GitHub-Login: EtienneLescot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/op/openscreen/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index cf12161b1079..a7da92664bae 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -121,7 +121,6 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       etiennelescot
-      Renna42
     ];
     mainProgram = "openscreen";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
