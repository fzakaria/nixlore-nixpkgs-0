From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] unciv: add maintainer iedame
Date: Wed, 21 Jan 2026 21:55:19 +0000
Message-ID: <482436.patch.9c9cfcfc1c2e@nixpkgs.nixlore.dev>
In-Reply-To: <482436@nixpkgs.nixlore.dev>
References: <482436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482436/commits/9c9cfcfc1c2ed2fa1f62a653f53f637bc0373d2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a0cf3bfc962fc8650b3b347275b4c118a101f2b3)
---
 pkgs/by-name/un/unciv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 93e954eaf113..cbf5a3663440 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     description = "Open-source Android/Desktop remake of Civ V";
     mainProgram = "unciv";
     homepage = "https://github.com/yairm210/Unciv";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.mpl20;
     platforms = lib.platforms.all;
