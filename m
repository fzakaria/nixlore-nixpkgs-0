From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbmate: 2.38.2 -> 2.39.0
Date: Wed, 09 Dec 2026 08:35:53 +0000
Message-ID: <599741.patch.685222c799a8@nixpkgs.nixlore.dev>
In-Reply-To: <599741@nixpkgs.nixlore.dev>
References: <599741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599741/commits/685222c799a85040110d8731739529f324af0c57
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amacneil/dbmate/compare/v2.38.2...v2.39.0

Changelog: https://github.com/amacneil/dbmate/releases/tag/v2.39.0
---
 pkgs/by-name/db/dbmate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbmate/package.nix b/pkgs/by-name/db/dbmate/package.nix
index c32133542d37..49846c77e966 100644
--- a/pkgs/by-name/db/dbmate/package.nix
+++ b/pkgs/by-name/db/dbmate/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dbmate";
-  version = "2.38.2";
+  version = "2.39.0";
 
   src = fetchFromGitHub {
     owner = "amacneil";
     repo = "dbmate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mDdfKAkguNQPnk2cRAxAc2S47CSy4B85lopLWqd8fZQ=";
+    hash = "sha256-NYeT63SC7r2+vUlUx5WnDjnXyA7wCzPMLmJqqthSuBw=";
   };
 
   vendorHash = "sha256-xsOz0OtvgDi9ztEMMuraVIlAq3EoqVFiwfImfmWRuz8=";
