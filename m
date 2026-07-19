From: "MA TE" <mdontsov2010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] extera-next: delete strictDeps and __structuredAttrs
Date: Sun, 19 Jul 2026 16:15:09 +0000
Message-ID: <543540.patch.01269e47bf78@nixpkgs.nixlore.dev>
In-Reply-To: <543540@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540/commits/01269e47bf78a879a7bd4aed838e50d72addbd23
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extera-next/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
index f96f249a4311..6230309925c9 100644
--- a/pkgs/by-name/ex/extera-next/package.nix
+++ b/pkgs/by-name/ex/extera-next/package.nix
@@ -35,8 +35,9 @@ flutter341.buildFlutterApplication (
   rec {
     pname = "extera-next";
     version = "unstable-2026-07-17";
-    strictDeps = true;
-    __structuredAttrs = true;
+    # this parameters brake build:
+    # strictDeps = true;
+    # __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "ExteraApp";
