From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] postgresql_16: 16.13 -> 16.14
Date: Fri, 15 May 2026 09:12:43 +0000
Message-ID: <520370.patch.6e1467d03b12@nixpkgs.nixlore.dev>
In-Reply-To: <520370@nixpkgs.nixlore.dev>
References: <520370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520370/commits/6e1467d03b12059a82da5f2f8f012b111dccdaa1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://www.postgresql.org/about/news/postgresql-184-1710-1614-1518-and-1423-released-3297/

(cherry picked from commit d16813a3c240e476eeb9f46a8b9f82f4284026e3)
---
 pkgs/servers/sql/postgresql/16.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/16.nix b/pkgs/servers/sql/postgresql/16.nix
index 45e381ced790..22027d48d97c 100644
--- a/pkgs/servers/sql/postgresql/16.nix
+++ b/pkgs/servers/sql/postgresql/16.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  version = "16.13";
-  rev = "refs/tags/REL_16_13";
-  hash = "sha256-Ue117xTq4RMQfq70mnXRBwqJ+IUigW27FvHY7I519ng=";
+  version = "16.14";
+  rev = "refs/tags/REL_16_14";
+  hash = "sha256-g2+OdB2dGIKBSFJ24Z3Yy7oRAFywNMSVDdWfnsaeJJQ=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql16/dont-use-locale-a-on-musl.patch?id=08a24be262339fd093e641860680944c3590238e";
