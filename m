From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dovecot_pigeonhole_2_4: 2.4.2 -> 2.4.3
Date: Fri, 27 Mar 2026 15:45:23 +0000
Message-ID: <504136.patch.37ef81756291@nixpkgs.nixlore.dev>
In-Reply-To: <504136@nixpkgs.nixlore.dev>
References: <504136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504136/commits/37ef8175629115d9505cf7255ea6f6d3d6123ddf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot_pigeonhole/2.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix b/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
index 5c33ad27e677..ad4da21371fc 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
@@ -1,12 +1,12 @@
 import ./generic.nix {
-  version = "2.4.2";
+  version = "2.4.3";
   url =
     {
       version,
       dovecotMajorMinor,
     }:
     "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-pigeonhole-${version}.tar.gz";
-  hash = "sha256-nXiBii9LGe6VkGKkUBpvlntuvkQbqhAOqeSwwJb/ghE=";
+  hash = "sha256-LQNhqYnBVICabluj8F07UOZR5frt6bd9JSyuHJDS6hc=";
   patches = fetchpatch: [
     ./max_lookup_size.patch
     # https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3066016707
