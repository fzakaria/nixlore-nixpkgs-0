From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedpkg: 1.47 -> 1.48
Date: Tue, 03 Nov 2026 01:02:43 +0000
Message-ID: <582496.patch.d28da5f1bed9@nixpkgs.nixlore.dev>
In-Reply-To: <582496@nixpkgs.nixlore.dev>
References: <582496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582496/commits/d28da5f1bed96e07b93f99f276480e9f49b95808
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fedpkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fedpkg/package.nix b/pkgs/by-name/fe/fedpkg/package.nix
index a7a76555395e..639988ab4e2b 100644
--- a/pkgs/by-name/fe/fedpkg/package.nix
+++ b/pkgs/by-name/fe/fedpkg/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fedpkg";
-  version = "1.47";
+  version = "1.48";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://forge.fedoraproject.org/packaging/fedpkg";
     tag = finalAttrs.version;
-    hash = "sha256-8vWiBm7Bp3pOv1tqhM9TKi0VubSaUMpUe5LUT1FZVRk=";
+    hash = "sha256-mgAgCAkmxos6IaWJietGjz+ZcNkjvSf/L3Y6xAhvqcY=";
   };
 
   # fedpkg defaults to reading its config from /etc/rpkg, point it at the
