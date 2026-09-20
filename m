From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fadein: 5.0.13 -> 5.0.14
Date: Sun, 20 Sep 2026 20:32:54 +0000
Message-ID: <565334.patch.bd82559c67b0@nixpkgs.nixlore.dev>
In-Reply-To: <565334@nixpkgs.nixlore.dev>
References: <565334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565334/commits/bd82559c67b02ce4e5036056e216defb0908e335
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fadein/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fadein/package.nix b/pkgs/by-name/fa/fadein/package.nix
index 2a02247d949e..3d2f7ccb1f21 100644
--- a/pkgs/by-name/fa/fadein/package.nix
+++ b/pkgs/by-name/fa/fadein/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation {
   pname = "fadein";
-  version = "5.0.13";
+  version = "5.0.14";
 
   src = fetchzip {
-    url = "https://web.archive.org/web/20260819062342/https://www.fadeinpro.com/download/demo/fadein-linux-x64-demo.tar.gz";
-    hash = "sha256-6rq4DyuE8W6BOeNSFvwm102nXqVSHeUEHXuZbh3fbdA=";
+    url = "https://web.archive.org/web/20260920202430/https://www.fadeinpro.com/download/demo/fadein-linux-x64-demo.tar.gz";
+    hash = "sha256-dgecUd/zuby13Ck5UXHLAkCnXPsC4dVuItQCHU/g8eo=";
   };
 
   strictDeps = true;
