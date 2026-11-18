From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: 17.0.1 -> 17.0.2
Date: Wed, 18 Nov 2026 19:09:55 +0000
Message-ID: <590027.patch.690bdfc8f33a@nixpkgs.nixlore.dev>
In-Reply-To: <590027@nixpkgs.nixlore.dev>
References: <590027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590027/commits/690bdfc8f33ae1b635971a8d3a3ae0cd5ce8088a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v17.0.2

(cherry picked from commit 2a871329403e516b3c59de9819f77a25d77d8d0c)
---
 pkgs/by-name/fo/forgejo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index dc8329099763..f48ab91bdf7f 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "17.0.1";
-  hash = "sha256-O12795/ydtEequagQfHfOhKTEp8QlmzsJe+RtlHC60A=";
-  npmDepsHash = "sha256-5TrydMO82d30L/EaWg3GI+yaBwG6tZS4IVs+dydpKRY=";
-  vendorHash = "sha256-vXjsZ08eez3oiLL2Um+uFX9YbrRnbq8q5Pj/P3mZTeY=";
+  version = "17.0.2";
+  hash = "sha256-IKC/Pw4LyKC5xXlcaGuCMMsnojMIpQXvXX75bbLpVPI=";
+  npmDepsHash = "sha256-AkDV0GPdoqjnvrDkMHn6VJVYVGIwvuPk5dv/HxUHD8Q=";
+  vendorHash = "sha256-clgLfIfTLdy61casS11MifItA7o+Sp24Bq7093Fw4xY=";
   lts = false;
   nixUpdateExtraArgs = [
     "--override-filename"
