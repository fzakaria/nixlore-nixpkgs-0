From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: remove stray patch
Date: Sat, 07 Nov 2026 15:44:51 +0000
Message-ID: <584543.patch.c4d1afc1299d@nixpkgs.nixlore.dev>
In-Reply-To: <584543@nixpkgs.nixlore.dev>
References: <584543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584543/commits/c4d1afc1299d0c9f6aca06a86f52857b3599711e
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

followup to / forgotten in #584169
---
 pkgs/by-name/ve/vencord/fix-deps.patch | 15 ---------------
 1 file changed, 15 deletions(-)
 delete mode 100644 pkgs/by-name/ve/vencord/fix-deps.patch

diff --git a/pkgs/by-name/ve/vencord/fix-deps.patch b/pkgs/by-name/ve/vencord/fix-deps.patch
deleted file mode 100644
index 468b00e4097c..000000000000
--- a/pkgs/by-name/ve/vencord/fix-deps.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index ddf8750c..655c9a7d 100644
---- a/pnpm-lock.yaml
-+++ b/pnpm-lock.yaml
-@@ -160,8 +160,8 @@ importers:
-         specifier: ^26.0.1
-         version: 26.0.1
-       '@types/react':
--        specifier: 18.3.1
--        version: 18.3.1
-+        specifier: 19.1.0
-+        version: 19.1.0
-       '@types/react-dom':
-         specifier: 18.3.1
-         version: 18.3.1
