From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] element: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:08 +0000
Message-ID: <581583.patch.cf590601cac8@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/cf590601cac88198613b2ca8b8778dfb182d48dc
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/el/element/package.nix b/pkgs/by-name/el/element/package.nix
index 30ffe6316b1a..53e5bb469a52 100644
--- a/pkgs/by-name/el/element/package.nix
+++ b/pkgs/by-name/el/element/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -24,6 +23,5 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/gennaro-tedesco/element";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.j0hax ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
