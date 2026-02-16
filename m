From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] postgresql_16: 16.11 -> 16.12
Date: Mon, 16 Feb 2026 12:12:51 +0000
Message-ID: <491013.patch.16d271d07041@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/16d271d070416666a34bb0056e6ea5f059932e1b
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgres/postgres/blob/REL_16_STABLE/doc/src/sgml/release-16.sgml

Security: CVE-2026-2003, CVE-2026-2004, CVE-2026-2005, CVE-2026-2006,
CVE-2026-2007

(cherry picked from commit e783d27e10f364b70a1a6e4ea4a0ef6abaed0cd1)
---
 pkgs/servers/sql/postgresql/16.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/16.nix b/pkgs/servers/sql/postgresql/16.nix
index 3e5b13a007eb..13ab44599795 100644
--- a/pkgs/servers/sql/postgresql/16.nix
+++ b/pkgs/servers/sql/postgresql/16.nix
@@ -1,7 +1,8 @@
 import ./generic.nix {
-  version = "16.11";
-  rev = "refs/tags/REL_16_11";
-  hash = "sha256-hxv+N+OWqiXmFmsB+SSYGKQLBbHtNMnneHFvOtUz8z4=";
+  version = "16.12";
+  # rev = "refs/tags/REL_16_12";
+  rev = "e15d96551f9760e62888b5082ad050329c1c4cdf";
+  hash = "sha256-1jkVElZTtp60Jgl5RyPT+8lalDYtjRDe9MxO3KMYJmU=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql16/dont-use-locale-a-on-musl.patch?id=08a24be262339fd093e641860680944c3590238e";
