From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.triton: add GaetanLepage to maintainers
Date: Fri, 13 Feb 2026 17:11:46 +0000
Message-ID: <490165.patch.d0f2d5b4c08d@nixpkgs.nixlore.dev>
In-Reply-To: <490165@nixpkgs.nixlore.dev>
References: <490165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490165/commits/d0f2d5b4c08d2fcc27768c459ec276d00b6a3185
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4129feaeaaeaccdecd6752bb7e46384fee94e0c7)
---
 pkgs/development/python-modules/triton/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index b33dfc898ea0..00be67831eb2 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -318,6 +318,7 @@ buildPythonPackage (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      GaetanLepage
       SomeoneSerge
       derdennisop
     ];
