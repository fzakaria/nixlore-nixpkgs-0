From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotty: 1.10.0 -> 1.11.0
Date: Fri, 06 Nov 2026 02:04:05 +0000
Message-ID: <583845.patch.0c20b9b6d2bb@nixpkgs.nixlore.dev>
In-Reply-To: <583845@nixpkgs.nixlore.dev>
References: <583845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583845/commits/0c20b9b6d2bbeaf01ebe2554886e2c60dfaf9507
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotty/package.nix b/pkgs/by-name/go/gotty/package.nix
index 6a01f2afc988..244b6cceb08b 100644
--- a/pkgs/by-name/go/gotty/package.nix
+++ b/pkgs/by-name/go/gotty/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotty";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "sorenisanerd";
     repo = "gotty";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-a9UohqBmhWwkbw5cgBui0xlbhiweqkYZpdKeAm94KPk=";
+    sha256 = "sha256-qWOwqX+ZAKlDhhkobHVXjBjAU8PDztSqqdAenoDo1MY=";
   };
 
   vendorHash = "sha256-MvNCq1kWhfVJz4h6G0yAwJd8Z4xRtcu2WjeEhoTW5L8=";
