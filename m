From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-7_0: pin to setuptools_80
Date: Sun, 12 Jul 2026 14:22:41 +0000
Message-ID: <541057.patch.daa55b26c62e@nixpkgs.nixlore.dev>
In-Reply-To: <541057@nixpkgs.nixlore.dev>
References: <541057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541057/commits/daa55b26c62e6940e12a3a92c2efcd7c1a603287
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mongodb> ModuleNotFoundError: No module named 'pkg_resources':
mongodb>   File "/build/source/SConstruct", line 22:
mongodb>     from pkg_resources import parse_version
---
 pkgs/servers/nosql/mongodb/mongodb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 91cd9715b6fe..81ff4297f58c 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -39,7 +39,7 @@ let
       pyyaml
       cheetah3
       psutil
-      setuptools
+      setuptools_80
       distutils
       packaging
       pymongo
