From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312: 3.12.15 -> 3.12.16
Date: Wed, 28 Oct 2026 18:09:52 +0000
Message-ID: <580173.patch.9ae583766ba0@nixpkgs.nixlore.dev>
In-Reply-To: <580173@nixpkgs.nixlore.dev>
References: <580173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580173/commits/9ae583766ba01e43f8d14e10cea25057444e6750
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.12.16/whatsnew/changelog.html

fixes CVE 2026-114583 and CVE 2026-115557
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index bade793efdf5..bf7f13b8209c 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -47,10 +47,10 @@
       sourceVersion = {
         major = "3";
         minor = "12";
-        patch = "15";
+        patch = "16";
         suffix = "";
       };
-      hash = "sha256-wsQyGWH6sPuZnWbgzs9SHCqzmUx5koc+qZ4wbBCU/Vo=";
+      hash = "sha256-wsQyGWH6sPuZnWbgzs9SHCqzmUx5koc0qZ4wbBCU/Vo=";
       inherit passthruFun;
     };
 
