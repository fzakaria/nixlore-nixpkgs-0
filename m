From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libnfs: meta: more accurate license
Date: Sun, 12 Jul 2026 14:17:25 +0000
Message-ID: <541055.patch.5dcc374e674d@nixpkgs.nixlore.dev>
In-Reply-To: <541055@nixpkgs.nixlore.dev>
References: <541055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541055/commits/5dcc374e674d7dd0396b058066b0e1f058099388
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does not change the derivation
---
 pkgs/by-name/li/libnfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libnfs/package.nix b/pkgs/by-name/li/libnfs/package.nix
index 60c527970028..7b18a7384332 100644
--- a/pkgs/by-name/li/libnfs/package.nix
+++ b/pkgs/by-name/li/libnfs/package.nix
@@ -28,9 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "NFS client library";
     homepage = "https://github.com/sahlberg/libnfs";
     license = with lib.licenses; [
-      lgpl2
-      bsd2
-      gpl3
+      lgpl21Plus # sources and includes
+      bsd2 # protocol definitions in *.x files
+      gpl3Plus # examples directory (not actually included in the derivation output)
     ];
     maintainers = with lib.maintainers; [ peterhoeg ];
     platforms = lib.platforms.unix;
