From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] runc: switch to makeBinaryWrapper
Date: Mon, 10 Nov 2025 11:43:53 +0000
Message-ID: <460325.patch.6fde3e5b5da9@nixpkgs.nixlore.dev>
In-Reply-To: <460325@nixpkgs.nixlore.dev>
References: <460325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460325/commits/6fde3e5b5da98dc4fecdbad3d5e9dbbebec075c7
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
(cherry picked from commit f63cfe57afdf7b6e614fade573fbcbc69941938e)
---
 pkgs/by-name/ru/runc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
index 236e85d728fb..684c7963509b 100644
--- a/pkgs/by-name/ru/runc/package.nix
+++ b/pkgs/by-name/ru/runc/package.nix
@@ -10,7 +10,7 @@
   libseccomp,
   libselinux,
   stdenv,
-  makeWrapper,
+  makeBinaryWrapper,
   nixosTests,
 }:
 
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [
     go-md2man
     installShellFiles
-    makeWrapper
+    makeBinaryWrapper
     pkg-config
     which
   ];
