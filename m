From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.brax: fix changelog
Date: Sun, 15 Feb 2026 21:49:51 +0000
Message-ID: <490836.patch.60290a41014c@nixpkgs.nixlore.dev>
In-Reply-To: <490836@nixpkgs.nixlore.dev>
References: <490836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490836/commits/60290a41014c61885bc06252d2f490e35d47997e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Skoh <101289702+SkohTV@users.noreply.github.com>
---
 pkgs/development/python-modules/brax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/brax/default.nix b/pkgs/development/python-modules/brax/default.nix
index 7c9544d79043..c6e0fdf3b632 100644
--- a/pkgs/development/python-modules/brax/default.nix
+++ b/pkgs/development/python-modules/brax/default.nix
@@ -105,7 +105,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/google/brax/blob/main/docs/release-notes/${finalAttrs.version}.md";
+    changelog = "https://github.com/google/brax/blob/main/docs/release-notes/${finalAttrs.src.tag}.md";
     description = "Massively parallel rigidbody physics simulation on accelerator hardware";
     homepage = "https://github.com/google/brax";
     license = lib.licenses.asl20;
