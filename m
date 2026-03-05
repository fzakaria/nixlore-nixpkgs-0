From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] r2modman: add hythera as maintainer
Date: Thu, 05 Mar 2026 00:09:49 +0000
Message-ID: <496731.patch.df98610d82cf@nixpkgs.nixlore.dev>
In-Reply-To: <496731@nixpkgs.nixlore.dev>
References: <496731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496731/commits/df98610d82cfb48f6581fb8d722fe28123b036e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf04ee55111be422fb07d22a539dddad9b23d041)
---
 pkgs/by-name/r2/r2modman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index 4763d2bd1207..2ed0e41efcad 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "r2modman";
     maintainers = with lib.maintainers; [
       huantian
+      hythera
     ];
     inherit (electron.meta) platforms;
   };
