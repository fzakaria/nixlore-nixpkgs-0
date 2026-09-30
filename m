From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qt6Packages.qtforkawesome: 0.3.1 -> 0.3.4
Date: Wed, 30 Sep 2026 15:20:53 +0000
Message-ID: <568701.patch.f5d47f2a6cbc@nixpkgs.nixlore.dev>
In-Reply-To: <568701@nixpkgs.nixlore.dev>
References: <568701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568701/commits/f5d47f2a6cbcb3ba24ffe82fb8178385549c71cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Martchus/qtforkawesome/compare/v0.3.1...v0.3.4
---
 pkgs/development/libraries/qtforkawesome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qtforkawesome/default.nix b/pkgs/development/libraries/qtforkawesome/default.nix
index 7f9b676a40e1..8dfe14ab993d 100644
--- a/pkgs/development/libraries/qtforkawesome/default.nix
+++ b/pkgs/development/libraries/qtforkawesome/default.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtforkawesome";
-  version = "0.3.1";
+  version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "Martchus";
     repo = "qtforkawesome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-djYgZt1mNmV5yLfQH/DPikfOPqtF11XZCTOfNXHur28=";
+    hash = "sha256-184s1BIGFO29uBDkAuSdekJctz4dbz2O5BQZGMW206Q=";
   };
 
   nativeBuildInputs = [
