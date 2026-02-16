From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] postgresql_14: 14.20 -> 14.21
Date: Mon, 16 Feb 2026 12:12:49 +0000
Message-ID: <491013.patch.d3d17121bf56@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/d3d17121bf56ad50c1a5489abc9c4ed738ab155f
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgres/postgres/blob/REL_14_STABLE/doc/src/sgml/release-14.sgml

Security: CVE-2026-2003, CVE-2026-2004, CVE-2026-2005, CVE-2026-2006,
CVE-2026-2007

(cherry picked from commit 4fa12916ebb6e2e6387491fd5037106dc4b2b0da)
---
 pkgs/servers/sql/postgresql/14.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index 4806945ce991..550f9747a66f 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,7 +1,8 @@
 import ./generic.nix {
-  version = "14.20";
-  rev = "refs/tags/REL_14_20";
-  hash = "sha256-5wWuS78yn1p+ZjlUy5jCf1mLq78D3iI7mWPBVTd1Ufk=";
+  version = "14.21";
+  # rev = "refs/tags/REL_14_21";
+  rev = "eb788b43371849237c61ba2747fc11e96c08d861";
+  hash = "sha256-9uG32BVzXOL2yAJmFVkIvEZJrmI5ToL7ojtivWmufL8=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
