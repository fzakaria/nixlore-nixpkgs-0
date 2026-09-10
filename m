From: "JesusMtnez" <jesusmartinez93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleek-todo: 2.0.26 -> 2.0.28
Date: Thu, 10 Sep 2026 09:26:12 +0000
Message-ID: <561863.patch.6e3178a46ff8@nixpkgs.nixlore.dev>
In-Reply-To: <561863@nixpkgs.nixlore.dev>
References: <561863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561863/commits/6e3178a46ff8defd7062f8c4c5209f304764a57d
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ransome1/sleek/releases/tag/v2.0.28
---
 pkgs/by-name/sl/sleek-todo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
index f6a67e927f45..9d8fc8cdaa72 100644
--- a/pkgs/by-name/sl/sleek-todo/package.nix
+++ b/pkgs/by-name/sl/sleek-todo/package.nix
@@ -10,7 +10,7 @@
 let
 
   pname = "sleek-todo";
-  version = "2.0.26";
+  version = "2.0.28";
 
   suffixMap = {
     aarch64-darwin = "mac-arm64.dmg";
@@ -26,9 +26,9 @@ let
     url = "https://github.com/ransome1/sleek/releases/download/v${version}/sleek-${version}-${suffix}";
     sha256 =
       {
-        aarch64-darwin = "sha256-cQ5c9qs3Icl5vwSoU0tCM5QbrqftYUwlBBzDGaggyOE=";
-        aarch64-linux = "sha256-zcMUCLzIseipG15PQXsECNz/baAYBEzOGxh3hvw6pdg=";
-        x86_64-linux = "sha256-QpeWbnSJTCFXrj/sy+Ava7dk2OlHCzaiDoIM29q9r44=";
+        aarch64-darwin = "sha256-+xqn/Ffm5p4NbWmvrCp2ViG/CGtRRXcw0gE8Cs19N2Y=";
+        aarch64-linux = "sha256-ujeXAJlB1sElk7bRlZ7dbTurKzD3IGRpHxsVNmUU5Ro=";
+        x86_64-linux = "sha256-VzZwONKFl/7l6HXn387UfTllrU+x14X9vK6FN3buimU=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");
   };
