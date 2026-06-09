From: "Ian" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/development/interpreters/supercollider/default.nix
Date: Tue, 09 Jun 2026 16:40:58 +0000
Message-ID: <530004.patch.fa06606839c3@nixpkgs.nixlore.dev>
In-Reply-To: <530004@nixpkgs.nixlore.dev>
References: <530004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530004/commits/fa06606839c32f047ab9f426b01f824bde10fed0
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Grimmauld <soeren@benjos.de>
---
 pkgs/development/interpreters/supercollider/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index eca57116e04b..6b73cdf7f5f3 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -75,7 +75,6 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DSC_WII=OFF"
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DSC_EL=${if useSCEL then "ON" else "OFF"}"
     (lib.cmakeBool "SC_USE_QTWEBENGINE" useQtWebEngine)
   ];
