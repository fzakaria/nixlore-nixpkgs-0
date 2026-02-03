From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lua-modules: delete unused flake8 file
Date: Tue, 03 Feb 2026 01:07:03 +0000
Message-ID: <486451.patch.c24c8aaef0ec@nixpkgs.nixlore.dev>
In-Reply-To: <486451@nixpkgs.nixlore.dev>
References: <486451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486451/commits/c24c8aaef0ecc7f34d18c5290bb2d219e93968e7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a325eebd210f373d75174792243f40bcbeea9a51)
---
 pkgs/development/lua-modules/updater/.flake8 | 8 --------
 1 file changed, 8 deletions(-)
 delete mode 100644 pkgs/development/lua-modules/updater/.flake8

diff --git a/pkgs/development/lua-modules/updater/.flake8 b/pkgs/development/lua-modules/updater/.flake8
deleted file mode 100644
index 7ad3e937c9a5..000000000000
--- a/pkgs/development/lua-modules/updater/.flake8
+++ /dev/null
@@ -1,8 +0,0 @@
-[flake8]
-# E111 => 4 spaces tabs
-# don't let spaces else it is not recognized
-# E123 buggy
-ignore =
-	E501,E265,E402
-
-max-line-length = 120
