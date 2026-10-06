From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmalloc: 0.7.5 -> 0.7.6
Date: Tue, 06 Oct 2026 22:22:49 +0000
Message-ID: <571088.patch.10d82c4e2d6b@nixpkgs.nixlore.dev>
In-Reply-To: <571088@nixpkgs.nixlore.dev>
References: <571088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571088/commits/10d82c4e2d6b3207299413b9385bbc4905c496f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snmalloc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snmalloc/package.nix b/pkgs/by-name/sn/snmalloc/package.nix
index 6ad92a03e2c1..be60134c981e 100644
--- a/pkgs/by-name/sn/snmalloc/package.nix
+++ b/pkgs/by-name/sn/snmalloc/package.nix
@@ -8,12 +8,12 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "snmalloc";
-  version = "0.7.5";
+  version = "0.7.6";
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "snmalloc";
     tag = finalAttrs.version;
-    hash = "sha256-1wgQilYHYjmKqhUhxA0wXF+OBPRH+hDPgVGMgVxqj4Y=";
+    hash = "sha256-+n1UT8ZsYhC7ydApvlNcuU7jDwGVD+DgKB6IGiFa+5Q=";
   };
 
   outputs = [
