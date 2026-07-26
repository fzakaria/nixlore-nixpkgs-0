From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioswitcher: 6.1.1 -> 6.1.3
Date: Sun, 26 Jul 2026 01:02:33 +0000
Message-ID: <545812.patch.b810e1a2324c@nixpkgs.nixlore.dev>
In-Reply-To: <545812@nixpkgs.nixlore.dev>
References: <545812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545812/commits/b810e1a2324c95beb996eefb673aaa70ea6b8aaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioswitcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 732d20dbfa25..68c57cc2a9a2 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioswitcher";
-  version = "6.1.1";
+  version = "6.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = "aioswitcher";
     tag = finalAttrs.version;
-    hash = "sha256-7jwrZqPRB9PLiDM3jN7VALiNtxPeTO4UQkb4LvU0BtE=";
+    hash = "sha256-keYdXySanOtJ0F/aT7KGvSB5GYFCDhwxXqUAMSXwYpA=";
   };
 
   __darwinAllowLocalNetworking = true;
