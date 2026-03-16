From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] telegram-desktop.tg_owt: 0-unstable-2025-06-02 -> 0-unstable-2025-12-12
Date: Mon, 16 Mar 2026 22:52:52 +0000
Message-ID: <500542.patch.4f9ab19ec9f4@nixpkgs.nixlore.dev>
In-Reply-To: <500542@nixpkgs.nixlore.dev>
References: <500542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500542/commits/4f9ab19ec9f4d25d4db5c1d5ae741a86d227b081
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/desktop-app/tg_owt/compare/62321fd7128ab2650b459d4195781af8185e46b5...d888bc3f79b4aa80333d8903410fa439db5f6696
(cherry picked from commit 52f7ddcb4222fc6adbe25a8a90ccd3f2d3c768e8)
---
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index 606260896580..58cf79a8e637 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation {
   pname = "tg_owt";
-  version = "0-unstable-2025-06-02";
+  version = "0-unstable-2025-12-12";
 
   src = fetchFromGitHub {
     owner = "desktop-app";
     repo = "tg_owt";
-    rev = "62321fd7128ab2650b459d4195781af8185e46b5";
-    hash = "sha256-l6EdHJLd42TU+4pLakdU3a5PLVxrxjta0CSRy5hVBFU=";
+    rev = "d888bc3f79b4aa80333d8903410fa439db5f6696";
+    hash = "sha256-ZiZ0HD4UNPJj1ZtoGroJRQBYeL/nwpp4B9GtXFcCA7M=";
     fetchSubmodules = true;
   };
 
