From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbolyze: 3.2.0 -> 3.3.0
Date: Mon, 04 May 2026 01:28:57 +0000
Message-ID: <516298.patch.4da2e97d7008@nixpkgs.nixlore.dev>
In-Reply-To: <516298@nixpkgs.nixlore.dev>
References: <516298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516298/commits/4da2e97d70086a7308c3dbd15bd73f6324ee3349
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbolyze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
index 690e38ca3313..25150f99145f 100644
--- a/pkgs/by-name/ge/gerbolyze/package.nix
+++ b/pkgs/by-name/ge/gerbolyze/package.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  version = "3.2.0";
+  version = "3.3.0";
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "gerbolyze";
     tag = "v${version}";
-    hash = "sha256-T3e0qoVD98u2lgCmQvof2SOqV8WkBkZrhnccURlJqsA=";
+    hash = "sha256-M3W88dTEGIlKcgorRKiT7WTXzD5pp0SPHDAJ65dj5Z8=";
     fetchSubmodules = true;
   };
 
