From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nss_3_114: 3.114 -> 3.114.1
Date: Mon, 25 Aug 2025 21:58:10 +0000
Message-ID: <436911.patch.324bee701621@nixpkgs.nixlore.dev>
In-Reply-To: <436911@nixpkgs.nixlore.dev>
References: <436911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436911/commits/324bee70162126c8c3ee60ce71fb74041f5ebc88
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_114_1.rst
---
 pkgs/development/libraries/nss/3_114.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nss/3_114.nix b/pkgs/development/libraries/nss/3_114.nix
index 92b0671c8a79..af578ffeb2e4 100644
--- a/pkgs/development/libraries/nss/3_114.nix
+++ b/pkgs/development/libraries/nss/3_114.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "3.114";
-  hash = "sha256-YVtXk1U9JtqfOH7+m/+bUI/yXJcydqjjGbCy/5xbMe8=";
+  version = "3.114.1";
+  hash = "sha256-xs7G5MHOd6mPVpBfDd2fFG2qw+5KypBTPqErbl0zfrk=";
   filename = "3_114.nix";
   versionRegex = "NSS_(3)_(114)(?:_(\\d+))?_RTM";
 }
