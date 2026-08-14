From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] sbt: add agilesteel as maintainer
Date: Fri, 14 Aug 2026 21:11:52 +0000
Message-ID: <552788.patch.8117b3d9ba32@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/8117b3d9ba32a0a5e9cf7e1e9f5a85a1b321d685
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 75486f4d0692..0c751e302e2e 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     description = "Build tool for Scala, Java and more";
     maintainers = with lib.maintainers; [
+      agilesteel
       kashw2
     ];
     platforms = lib.platforms.unix;
