From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] postgresql_19: 19rc2 -> 19.0
Date: Thu, 19 Nov 2026 18:50:08 +0000
Message-ID: <590556.patch.7a917a68acb8@nixpkgs.nixlore.dev>
In-Reply-To: <590556@nixpkgs.nixlore.dev>
References: <590556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590556/commits/7a917a68acb83d30b262d746eb2b202731135c77
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement:
https://www.postgresql.org/about/news/postgresql-19-released-3449/

Release Notes:
https://www.postgresql.org/docs/19/release-19.html
---
 pkgs/servers/sql/postgresql/19.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/19.nix b/pkgs/servers/sql/postgresql/19.nix
index e481440e1ee5..f9e632160286 100644
--- a/pkgs/servers/sql/postgresql/19.nix
+++ b/pkgs/servers/sql/postgresql/19.nix
@@ -1,7 +1,7 @@
 {
-  version = "19rc2";
-  rev = "refs/tags/REL_19_RC2";
-  hash = "sha256-udWcl8t/OTBVfhpb10+qBQhB5MNbCrnFQtPMbYuV008=";
+  version = "19.0";
+  rev = "refs/tags/REL_19_0";
+  hash = "sha256-nto9w6pCC15nFiVtH7ZeZS00RxNNy85ZzjZVhqgq3Gc=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
