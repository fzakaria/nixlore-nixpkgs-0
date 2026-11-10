From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] postgresql_19: 19rc1 -> 19rc2
Date: Tue, 10 Nov 2026 08:41:59 +0000
Message-ID: <586000.patch.3e65054fc799@nixpkgs.nixlore.dev>
In-Reply-To: <586000@nixpkgs.nixlore.dev>
References: <586000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586000/commits/3e65054fc79943b92f1fe18ebc540cdf4ffbe201
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/19.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/19.nix b/pkgs/servers/sql/postgresql/19.nix
index d75d3aad6f3a..b778a97b388c 100644
--- a/pkgs/servers/sql/postgresql/19.nix
+++ b/pkgs/servers/sql/postgresql/19.nix
@@ -1,7 +1,7 @@
 {
-  version = "19rc1";
-  rev = "refs/tags/REL_19_RC1";
-  hash = "sha256-MAe7E++6Wt9N9XDJ+4ALqJ7lJLQXbDvS7ygd//b7q7Q=";
+  version = "19rc2";
+  rev = "dffcca2e3c81178c64d4c1f44543a3507d0b7508";
+  hash = "sha256-udWcl8t/OTBVfhpb10+qBQhB5MNbCrnFQtPMbYuV008=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
