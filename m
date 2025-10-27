From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 1.14.0 -> 1.14.1
Date: Mon, 27 Oct 2025 14:40:00 +0000
Message-ID: <456215.patch.29bd1619d8d6@nixpkgs.nixlore.dev>
In-Reply-To: <456215@nixpkgs.nixlore.dev>
References: <456215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456215/commits/29bd1619d8d62e43faf5da772bb66e9d2fe12a5c
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pocket-id/pocket-id/compare/v1.14.0...v1.14.1

Changelog: https://github.com/pocket-id/pocket-id/releases/tag/v1.14.1
---
 pkgs/by-name/po/pocket-id/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 80a237992883..4507f4b20cf0 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -11,13 +11,13 @@
 
 buildGo125Module (finalAttrs: {
   pname = "pocket-id";
-  version = "1.14.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5F3XchB3kl54Sm45yD9giRd1K3xwPNhFAVYILyY3f2Q=";
+    hash = "sha256-PnZKlJ6smwpgijqQM5xTcopyGJfO2pebiEJhEIdAOFk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
