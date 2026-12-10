From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] python3Packages.rns: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:55 +0000
Message-ID: <600188.patch.a85b308b2a2e@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/a85b308b2a2e7d175ffdc7bf11d48d01fe3ed678
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1a0bc15290a35d2b9f150bb5dc2f777a18cd8193)
---
 pkgs/development/python-modules/rns/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index f5c419350e08..03f38f23a920 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -50,7 +50,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/markqvist/Reticulum/blob/${finalAttrs.version}/Changelog.md";
     license = lib.licenses.reticulum;
     maintainers = with lib.maintainers; [
-      drupol
       fab
       qbit
     ];
