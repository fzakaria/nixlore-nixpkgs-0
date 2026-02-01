From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] ci/supportedBranches: remove unused shebang
Date: Sun, 01 Feb 2026 05:29:48 +0000
Message-ID: <485846.patch.3f1f60cd8d16@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/3f1f60cd8d1696f12a1f426e8351b7c935494396
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/supportedBranches.js | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js
index ebccc769a876..29871eecd1a8 100755
--- a/ci/supportedBranches.js
+++ b/ci/supportedBranches.js
@@ -1,8 +1,3 @@
-#!/usr/bin/env nix-shell
-/*
-#!nix-shell -i node -p nodejs
-*/
-
 const typeConfig = {
   master: ['development', 'primary'],
   release: ['development', 'primary'],
