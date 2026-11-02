From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qtile{,-extras}: remove arjan from maintainer
Date: Mon, 02 Nov 2026 12:25:23 +0000
Message-ID: <582214.patch.f63ed117aa05@nixpkgs.nixlore.dev>
In-Reply-To: <582214@nixpkgs.nixlore.dev>
References: <582214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582214/commits/f63ed117aa0595d5df7e6d759ec2cd20c954c5ac
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile-extras/default.nix | 2 +-
 pkgs/development/python-modules/qtile/default.nix        | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index c1721069024c..6f6bf15b4e08 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -104,6 +104,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/elParaguayo/qtile-extras";
     changelog = "https://github.com/elParaguayo/qtile-extras/blob/${finalAttrs.src.tag}/CHANGELOG";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ arjan-s ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index ce575f2151b9..9ebe807a0a69 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -224,7 +224,6 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "qtile";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      arjan-s
       sigmanificient
     ];
   };
