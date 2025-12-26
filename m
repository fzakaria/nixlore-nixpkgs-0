From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] linkwarden: 2.13.3 -> 2.13.4
Date: Fri, 26 Dec 2025 20:15:21 +0000
Message-ID: <474419.patch.b0bcd108e2c9@nixpkgs.nixlore.dev>
In-Reply-To: <474419@nixpkgs.nixlore.dev>
References: <474419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474419/commits/b0bcd108e2c98f96f32d9df096ddb048f70a793c
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a9f7f1511722899879c93a4625fe1445b8e317e)
---
 pkgs/by-name/li/linkwarden/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index 9d96c21998c2..f0fa1bda1f2b 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -49,13 +49,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "linkwarden";
-  version = "2.13.3";
+  version = "2.13.4";
 
   src = fetchFromGitHub {
     owner = "linkwarden";
     repo = "linkwarden";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1umKdx6f7/ToXLrrrAB2oRXdCZAbNx0xR/q6iCSnZYw=";
+    hash = "sha256-Z5yf9EyKoAeSauTst3BT/M/J2jrrTvnlJmJaYB9SIaw=";
   };
 
   patches = [
