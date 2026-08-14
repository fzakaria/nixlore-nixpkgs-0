From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] coursier: add agilesteel as maintainer
Date: Fri, 14 Aug 2026 21:06:33 +0000
Message-ID: <552784.patch.a614f2623a8f@nixpkgs.nixlore.dev>
In-Reply-To: <552784@nixpkgs.nixlore.dev>
References: <552784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552784/commits/a614f2623a8f679523667e463be653cc2bf30256
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/co/coursier/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/coursier/package.nix b/pkgs/by-name/co/coursier/package.nix
index 37956eb27c4a..0633908d5fe9 100644
--- a/pkgs/by-name/co/coursier/package.nix
+++ b/pkgs/by-name/co/coursier/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       adelbertc
+      agilesteel
     ];
     platforms = lib.platforms.all;
   };
