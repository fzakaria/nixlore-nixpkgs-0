From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fadein: 5.0.14 -> 5.0.15
Date: Tue, 29 Sep 2026 23:07:22 +0000
Message-ID: <568421.patch.244653cc6e1a@nixpkgs.nixlore.dev>
In-Reply-To: <568421@nixpkgs.nixlore.dev>
References: <568421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568421/commits/244653cc6e1ac78652eca1d0a256c43c1df05448
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fadein/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fadein/package.nix b/pkgs/by-name/fa/fadein/package.nix
index 3d2f7ccb1f21..c1783b2576c0 100644
--- a/pkgs/by-name/fa/fadein/package.nix
+++ b/pkgs/by-name/fa/fadein/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation {
   pname = "fadein";
-  version = "5.0.14";
+  version = "5.0.15";
 
   src = fetchzip {
-    url = "https://web.archive.org/web/20260920202430/https://www.fadeinpro.com/download/demo/fadein-linux-x64-demo.tar.gz";
-    hash = "sha256-dgecUd/zuby13Ck5UXHLAkCnXPsC4dVuItQCHU/g8eo=";
+    url = "https://web.archive.org/web/20260929081038/https://www.fadeinpro.com/download/demo/fadein-linux-x64-demo.tar.gz";
+    hash = "sha256-pfpdAouRUTL8NhemKDybzi6B2J2Y/DCTfWZpmt1kMQU=";
   };
 
   strictDeps = true;
