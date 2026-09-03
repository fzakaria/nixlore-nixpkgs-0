From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bfg-repo-cleaner: specify gpl3Plus license
Date: Thu, 03 Sep 2026 05:50:32 +0000
Message-ID: <559381.patch.e3ab644e23bf@nixpkgs.nixlore.dev>
In-Reply-To: <559381@nixpkgs.nixlore.dev>
References: <559381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559381/commits/e3ab644e23bff3b009a8c8bfba8d6336c70a7af5
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was already known as "GPL v3 or above" in earlier versions,
and 1.15.0 also clarifies it in build.sbt:
https://github.com/rtyley/bfg-repo-cleaner/commit/18fccae87824ad9c216136572e6b85892df44146#diff-5634c415cd8c8504fdb973a3ed092300b43c4b8fc1e184f7249eb29a55511f91R10
---
 pkgs/by-name/bf/bfg-repo-cleaner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bf/bfg-repo-cleaner/package.nix b/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
index f226fc272722..aa487e75234e 100644
--- a/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
+++ b/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
       beautiful (can use Scala instead of bash to script customizations).
     '';
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.changlinli ];
     mainProgram = "bfg";
     platforms = lib.platforms.unix;
