From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] postgresql_14: 14.24 -> 14.25
Date: Tue, 10 Nov 2026 08:41:54 +0000
Message-ID: <586000.patch.6ff3dc26d989@nixpkgs.nixlore.dev>
In-Reply-To: <586000@nixpkgs.nixlore.dev>
References: <586000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586000/commits/6ff3dc26d9899433ec75a4648cebe9b2b8c56348
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/14.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index 056ff5ab18f3..c5aecf935f6e 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,7 +1,7 @@
 {
-  version = "14.24";
-  rev = "refs/tags/REL_14_24";
-  hash = "sha256-yfZJFXk10vJ4QEhbUXe1gtz8rBS2YOEcD3unEjSHzjk=";
+  version = "14.25";
+  rev = "9adcf5f8847e0f485a390b1d3ea40688068d71bd";
+  hash = "sha256-sPOtXwzoU1Gr5YBXwEy3Zi45Aoziv4ZGi4wCXAKUX2o=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
