From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libretro.melondsds: fetch libretro-common from libretro
Date: Thu, 12 Nov 2026 14:12:39 +0000
Message-ID: <587210.patch.b580a6bac48b@nixpkgs.nixlore.dev>
In-Reply-To: <587210@nixpkgs.nixlore.dev>
References: <587210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587210/commits/b580a6bac48b4372a022f6b6e350ae3aee3f5b12
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FetchDependencies.cmake pins libretro-common from
github.com/libretro/libretro-common, not the JesseTG fork; the commit
and hash are the same.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/melondsds.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/melondsds.nix b/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
index aba5ecabb75b..5574af699225 100644
--- a/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
@@ -32,7 +32,7 @@ let
     hash = "sha256-55LrwWBPljMMoTOKsmZIBiVICFNm9Gr/GJlCvdKWUkA=";
   };
   libretro-common-src = fetchFromGitHub {
-    owner = "JesseTG";
+    owner = "libretro";
     repo = "libretro-common";
     rev = "fa8a1b572a444fcb552007019f8caf68281108aa";
     hash = "sha256-kI0hHiEr64wKvMF4di3rUMwoM2dEjEzpSPHFNILj6oE=";
