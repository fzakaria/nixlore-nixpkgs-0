From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2026-11-27 -> 0-unstable-2026-11-30
Date: Mon, 07 Dec 2026 22:32:51 +0000
Message-ID: <598981.patch.2c5178423965@nixpkgs.nixlore.dev>
In-Reply-To: <598981@nixpkgs.nixlore.dev>
References: <598981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598981/commits/2c5178423965e9360f74f078d4d8b969c9baec0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
index 6c170c1dfced..a81ff576e9de 100644
--- a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2026-11-27";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "349bc90ce4963b73120104590b3d6d893c9df8ce";
-    hash = "sha256-Efv9JJ7jjWKXHVK2cr3xWFaFTmTdRR/3BOYQdOk7rPo=";
+    rev = "d613c2c38f6d30aea69394f62d26a45a8a0932dc";
+    hash = "sha256-chquHS+0TLn057EprydY795GVWs8gE4tyZxMlDsl3Sc=";
   };
 
   makefile = "Makefile";
