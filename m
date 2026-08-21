From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quark: Fix invalid unstable version scheme
Date: Fri, 21 Aug 2026 21:08:15 +0000
Message-ID: <555199.patch.1468c69235bc@nixpkgs.nixlore.dev>
In-Reply-To: <555199@nixpkgs.nixlore.dev>
References: <555199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555199/commits/1468c69235bc7bc6d013530f43a07b60721b3ceb
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/qu/quark/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quark/package.nix b/pkgs/by-name/qu/quark/package.nix
index 3518ff551b47..483386d7a666 100644
--- a/pkgs/by-name/qu/quark/package.nix
+++ b/pkgs/by-name/qu/quark/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "quark";
-  version = "unstable-2021-02-22";
+  version = "0-unstable-2021-02-22";
 
   src = fetchgit {
     url = "git://git.suckless.org/quark";
