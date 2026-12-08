From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shipwright: 9.3.1 -> 9.3.2
Date: Tue, 08 Dec 2026 23:40:58 +0000
Message-ID: <599637.patch.daa781c24b61@nixpkgs.nixlore.dev>
In-Reply-To: <599637@nixpkgs.nixlore.dev>
References: <599637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599637/commits/daa781c24b61eb10902c5d59a4d915cfdec79e1d
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/HarbourMasters/Shipwright/releases/tag/9.3.2
---
 pkgs/by-name/sh/shipwright/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index f3d8aca0b106..2326e5209a24 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -125,12 +125,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shipwright";
-  version = "9.3.1";
+  version = "9.3.2";
   src = fetchFromGitHub {
     owner = "harbourmasters";
     repo = "shipwright";
     tag = finalAttrs.version;
-    hash = "sha256-ORMsS32vJ3sfiwZHkIKPzuhO4ienKtFoEfCy1LjIAic=";
+    hash = "sha256-d41k9njFy1NoSdSNRYYbhFWxv7m7MkL4bY0YsVkZh9M=";
     fetchSubmodules = true;
     branchName = "develop-dewey";
     postCheckout = ''
