From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] zapzap: 7.4.4 -> 7.4.5
Date: Thu, 26 Nov 2026 11:21:40 +0000
Message-ID: <593578.patch.92d3ae7d56a4@nixpkgs.nixlore.dev>
In-Reply-To: <593578@nixpkgs.nixlore.dev>
References: <593578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593578/commits/92d3ae7d56a4cdf49d5d254af77135f65832c9c2
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11913ec34f2b6e2a181da18cc2fc4018373f011d)
---
 pkgs/by-name/za/zapzap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index c340965063c2..bcb209bf851f 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -25,14 +25,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zapzap";
-  version = "7.4.4";
+  version = "7.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = finalAttrs.version;
-    hash = "sha256-r0Ozwbbv7n6rMuivGDtvoTZRYU/yHxVwJ++pH0D/tSA=";
+    hash = "sha256-cJUNOUaS39WKJrlM+jYezTGHw5obGsn6bmpyyqWg5tc=";
   };
 
   nativeBuildInputs = [
