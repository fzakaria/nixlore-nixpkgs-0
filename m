From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] duplicity: clean up dependencies
Date: Sat, 25 Oct 2025 15:59:33 +0000
Message-ID: <455572.patch.7588e20e7ae9@nixpkgs.nixlore.dev>
In-Reply-To: <455572@nixpkgs.nixlore.dev>
References: <455572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455572/commits/7588e20e7ae954a38671568f22ae0ff0c898039e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b16459bfd1df53ddf26d22fe4fd07ea52ac7a5c9)
---
 pkgs/by-name/du/duplicity/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index c17170b20433..2465599d3bde 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -79,16 +79,10 @@ let
       [
         b2sdk
         boto3
-        cffi
-        cryptography
-        ecdsa
         idna
         pygobject3
         fasteners
-        lockfile
         paramiko
-        pyasn1
-        pycrypto
         # Currently marked as broken.
         # pydrive2
         future
