From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipass: 2026.09.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 17:46:56 +0000
Message-ID: <597138.patch.d621ceb8a5fc@nixpkgs.nixlore.dev>
In-Reply-To: <597138@nixpkgs.nixlore.dev>
References: <597138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597138/commits/d621ceb8a5fc3981582976f99f1043355989a7f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c1c359941378eb48bcfb3e365ee1a80ca49ec02)
---
 pkgs/by-name/ch/chipass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
index aa428b7f09c9..e6460a58b9b9 100644
--- a/pkgs/by-name/ch/chipass/package.nix
+++ b/pkgs/by-name/ch/chipass/package.nix
@@ -35,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chipass";
-  version = "2026.09.0";
+  version = "2026.11.2";
 
   src = fetchFromCodeberg {
     owner = "ChiPass";
     repo = "ChiPass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6nA7NziEgiQolhx5cGdyZZTJ5JcKWz9WQOiJ3JiZ6UQ=";
+    hash = "sha256-eyUoYz/DCCNoCkOAzitgcJMndb/06/jsl0Gu0SOlrnQ=";
   };
 
   strictDeps = true;
