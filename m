From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytelegrambotapi: remove aioredis usage
Date: Wed, 02 Sep 2026 16:39:42 +0000
Message-ID: <559206.patch.99d637809ae6@nixpkgs.nixlore.dev>
In-Reply-To: <559206@nixpkgs.nixlore.dev>
References: <559206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559206/commits/99d637809ae64b97c1155adef4988e01d0fd1e1a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aioredis has been removed upstream from `optional-dependencies` with
https://github.com/eternnoir/pyTelegramBotAPI/commit/adae7a9ba4b137a3ed46db48a8a52cf0b089b692.
---
 pkgs/development/python-modules/pyTelegramBotAPI/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
index 1be38a13da72..618b9fb7137c 100644
--- a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
+++ b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   aiohttp,
-  aioredis,
   buildPythonPackage,
   coloredlogs,
   fastapi,
@@ -35,7 +34,6 @@ buildPythonPackage (finalAttrs: {
     json = [ ujson ];
     PIL = [ pillow ];
     redis = [ redis ];
-    aioredis = [ aioredis ];
     aiohttp = [ aiohttp ];
     fastapi = [ fastapi ];
     uvicorn = [ uvicorn ];
