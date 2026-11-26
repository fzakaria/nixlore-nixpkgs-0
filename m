From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] zapzap: 7.4.2 -> 7.4.4
Date: Thu, 26 Nov 2026 11:21:39 +0000
Message-ID: <593578.patch.c7d8991ece5f@nixpkgs.nixlore.dev>
In-Reply-To: <593578@nixpkgs.nixlore.dev>
References: <593578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593578/commits/c7d8991ece5f9f3484317b93ce6499ed2ee0f86d
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c873704311ba3d687c0a8b35114bbca1ab319729)
---
 pkgs/by-name/za/zapzap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 54e6601baebe..c340965063c2 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -25,14 +25,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zapzap";
-  version = "7.4.2";
+  version = "7.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = finalAttrs.version;
-    hash = "sha256-8qyMUNFngWJtbyUOB6tRhXvUnZDq/yaLgM6OWdiuzxw=";
+    hash = "sha256-r0Ozwbbv7n6rMuivGDtvoTZRYU/yHxVwJ++pH0D/tSA=";
   };
 
   nativeBuildInputs = [
