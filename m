From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] percona-server_8_0: 8.0.45-36 -> 8.0.46-37
Date: Wed, 10 Jun 2026 19:23:17 +0000
Message-ID: <530483.patch.1d0cc382d9a5@nixpkgs.nixlore.dev>
In-Reply-To: <530483@nixpkgs.nixlore.dev>
References: <530483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530483/commits/1d0cc382d9a5aa62e4ac2df4bdc0b59078d9c9be
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.percona.com/percona-server/8.0/release-notes/8.0.46-37.html

Not-cherry-picked-because: Dropped on 26.05, unstable already
---
 pkgs/servers/sql/percona-server/8_0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
index 2b6ca883e75a..3ace68886132 100644
--- a/pkgs/servers/sql/percona-server/8_0.nix
+++ b/pkgs/servers/sql/percona-server/8_0.nix
@@ -43,11 +43,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "percona-server";
-  version = "8.0.45-36";
+  version = "8.0.46-37";
 
   src = fetchurl {
     url = "https://downloads.percona.com/downloads/Percona-Server-8.0/Percona-Server-${finalAttrs.version}/source/tarball/percona-server-${finalAttrs.version}.tar.gz";
-    hash = "sha256-E3zbJKH1uK+9H+84RXuY6tjXPjzHPCKjxvrMlKs4cd4=";
+    hash = "sha256-zt/zwZH/Fg38DOHFdEQBZfPyv+emIWmRcK300dxVZhc=";
   };
 
   nativeBuildInputs = [
