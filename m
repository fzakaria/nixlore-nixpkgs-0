From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: 3.125 -> 3.125.1
Date: Tue, 03 Nov 2026 11:48:02 +0000
Message-ID: <582652.patch.22d49f159141@nixpkgs.nixlore.dev>
In-Reply-To: <582652@nixpkgs.nixlore.dev>
References: <582652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582652/commits/22d49f159141c4deeab635a100a867f8775e0892
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mozilla/nss/blob/master/doc/src/releases/nss_3_125_1.md
---
 pkgs/development/libraries/nss/esr.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nss/esr.nix b/pkgs/development/libraries/nss/esr.nix
index 4b5b795664fe..6b43277e127d 100644
--- a/pkgs/development/libraries/nss/esr.nix
+++ b/pkgs/development/libraries/nss/esr.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "3.125";
-  hash = "sha256-pIRoFJYsQZzI+hJcNzTX+WT91tfXDygWE0RrirfyBPc=";
+  version = "3.125.1";
+  hash = "sha256-wDS74N0i3+easINZb2uq7FbcgrxXhUee5BLJlTTgEk8=";
   filename = "esr.nix";
   versionRegex = "NSS_(3)_(125)(?:_(\\d+))?_RTM";
 }
