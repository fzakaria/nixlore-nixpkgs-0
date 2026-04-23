From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] materialgram: 6.4.0.1 -> 6.7.7.1
Date: Thu, 23 Apr 2026 22:24:59 +0000
Message-ID: <512931.patch.efbc4105c932@nixpkgs.nixlore.dev>
In-Reply-To: <512931@nixpkgs.nixlore.dev>
References: <512931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512931/commits/efbc4105c932d540f5f9c3f8ca432c75f36de442
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kukuruzka165/materialgram/compare/v6.4.0.1...v6.7.7.1

Changelog: https://github.com/kukuruzka165/materialgram/releases/tag/v6.7.7.1
---
 pkgs/by-name/ma/materialgram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index c84e123cb96d..d63199543aac 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -11,12 +11,12 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "6.4.0.1";
+      version = "6.7.7.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
-        hash = "sha256-aNgvuuowyhEYUm5ie2vxCsdpaDuuZ/3xZJqWA0bN5Lc=";
+        hash = "sha256-Cy0ooQZOhfE+QBaRDblKXhmqYsKJ0TfeHsfJaVLVn8o=";
         tag = "v${finalAttrs.version}";
         fetchSubmodules = true;
       };
