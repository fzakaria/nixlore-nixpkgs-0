From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lue: cleanup
Date: Fri, 14 Aug 2026 09:35:48 +0000
Message-ID: <552602.patch.f02564d0ac85@nixpkgs.nixlore.dev>
In-Reply-To: <552602@nixpkgs.nixlore.dev>
References: <552602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552602/commits/f02564d0ac85c337cff069cd14aa6e67b489fb57
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lue/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/lu/lue/package.nix b/pkgs/by-name/lu/lue/package.nix
index 93812a75f75a..566c17ae9e73 100644
--- a/pkgs/by-name/lu/lue/package.nix
+++ b/pkgs/by-name/lu/lue/package.nix
@@ -3,7 +3,6 @@
   python3,
   fetchFromGitHub,
   ffmpeg,
-  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -45,8 +44,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   makeWrapperArgs = [ "--prefix PATH :${lib.makeBinPath [ ffmpeg ]}" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Terminal eBook Reader with Text-to-Speech";
     homepage = "https://github.com/paulilaaso/lue";
